<#
.SYNOPSIS
Reusable FFmpeg filter builders for Betrocity card-table zooms and templates.
#>

function Format-InvariantDouble {
    param([double]$Value, [int]$Digits = 4)
    return ([math]::Round($Value, $Digits)).ToString([System.Globalization.CultureInfo]::InvariantCulture)
}

function Get-CardTableZoomFilter {
    <#
    .SYNOPSIS
    Builds a smooth 60fps FFmpeg zoom-in -> hold -> zoom-out filter chain focused on
    where cards are picked, flipped, and arranged on Blackjack / table-game clips.

    .EXAMPLE
    # Single card-reveal zoom:
    Get-CardTableZoomFilter -ZoomInStart 0.40 -ZoomInDuration 0.35 -HoldDuration 1.60 -ZoomOutDuration 0.35

    .EXAMPLE
    # Multiple card-action windows in one clip:
    Get-CardTableZoomFilter -Windows @(
        @{ Start = 0.40; In = 0.30; Hold = 1.40; Out = 0.30; MaxZoom = 1.42; FocusX = 0.52; FocusY = 0.78 },
        @{ Start = 14.00; In = 0.35; Hold = 1.80; Out = 0.35; MaxZoom = 1.48; FocusX = 0.52; FocusY = 0.76 }
    )
    #>
    [CmdletBinding()]
    param(
        [hashtable[]]$Windows = @(),
        [double]$ZoomInStart = 0.40,
        [double]$ZoomInDuration = 0.35,
        [double]$HoldDuration = 1.60,
        [double]$ZoomOutDuration = 0.35,
        [double]$MaxZoom = 1.45,
        [double]$FocusX = 0.52,
        [double]$FocusY = 0.78,
        [int]$OutWidth = 1080,
        [int]$OutHeight = 854,
        [int]$Fps = 60,
        [string]$InputPad = "vgame_crop",
        [string]$OutputPad = "vgame"
    )

    if (-not $Windows -or $Windows.Count -eq 0) {
        $Windows = @(
            @{
                Start   = $ZoomInStart
                In      = $ZoomInDuration
                Hold    = $HoldDuration
                Out     = $ZoomOutDuration
                MaxZoom = $MaxZoom
                FocusX  = $FocusX
                FocusY  = $FocusY
            }
        )
    }

    $normalized = foreach ($w in $Windows) {
        $s   = [double]$w.Start
        $dIn = [double]($(if ($null -ne $w.In) { $w.In } else { $ZoomInDuration }))
        $h   = [double]($(if ($null -ne $w.Hold) { $w.Hold } else { $HoldDuration }))
        $dOut = [double]($(if ($null -ne $w.Out) { $w.Out } else { $ZoomOutDuration }))
        $mz  = [double]($(if ($null -ne $w.MaxZoom) { $w.MaxZoom } else { $MaxZoom }))
        $fx  = [double]($(if ($null -ne $w.FocusX) { $w.FocusX } else { $FocusX }))
        $fy  = [double]($(if ($null -ne $w.FocusY) { $w.FocusY } else { $FocusY }))

        if ($dIn -le 0 -or $dOut -le 0 -or $h -lt 0) {
            throw "Zoom durations must have In > 0, Out > 0, Hold >= 0."
        }
        if ($mz -le 1.0) { continue }

        $t0 = $s
        $t1 = $t0 + $dIn
        $t2 = $t1 + $h
        $t3 = $t2 + $dOut

        $panSpan = 1.0 - (1.0 / $mz)
        $ax = [math]::Max(0.0, [math]::Min(1.0, ($fx - (0.5 / $mz)) / $panSpan))
        $ay = [math]::Max(0.0, [math]::Min(1.0, ($fy - (0.5 / $mz)) / $panSpan))

        [PSCustomObject]@{
            t0 = $t0; t1 = $t1; t2 = $t2; t3 = $t3
            dIn = $dIn; dOut = $dOut; mz = $mz; dz = ($mz - 1.0)
            ax = $ax; ay = $ay
        }
    }

    $normalized = @($normalized | Sort-Object t0)
    if ($normalized.Count -eq 0) {
        return "[$InputPad]scale=${OutWidth}:${OutHeight}:flags=lanczos,cas=0.20[$OutputPad]"
    }

    for ($i = 1; $i -lt $normalized.Count; $i++) {
        if ($normalized[$i].t0 -lt $normalized[$i - 1].t3) {
            throw "Overlapping card zoom windows at index $i ($($normalized[$i].t0) < $($normalized[$i - 1].t3))."
        }
    }

    $zExpr = "1"
    $axExpr = (Format-InvariantDouble $normalized[0].ax)
    $ayExpr = (Format-InvariantDouble $normalized[0].ay)

    if ($normalized.Count -eq 1) {
        $win = $normalized[0]
        $t0s = Format-InvariantDouble $win.t0
        $t1s = Format-InvariantDouble $win.t1
        $t2s = Format-InvariantDouble $win.t2
        $t3s = Format-InvariantDouble $win.t3
        $dIns = Format-InvariantDouble $win.dIn
        $dOuts = Format-InvariantDouble $win.dOut
        $mzs = Format-InvariantDouble $win.mz
        $dzs = Format-InvariantDouble $win.dz
        $zExpr = "if(lt(it,$t0s),1,if(lt(it,$t1s),1+${dzs}*(0.5-0.5*cos(PI*(it-$t0s)/$dIns)),if(lt(it,$t2s),${mzs},if(lt(it,$t3s),${mzs}-${dzs}*(0.5-0.5*cos(PI*(it-$t2s)/$dOuts)),1))))"
    } else {
        # Sum active bell pulses (safe because windows are validated non-overlapping) and switch anchor per window
        $terms = New-Object System.Collections.Generic.List[string]
        foreach ($win in $normalized) {
            $t0s = Format-InvariantDouble $win.t0
            $t1s = Format-InvariantDouble $win.t1
            $t2s = Format-InvariantDouble $win.t2
            $t3s = Format-InvariantDouble $win.t3
            $dIns = Format-InvariantDouble $win.dIn
            $dOuts = Format-InvariantDouble $win.dOut
            $dzs = Format-InvariantDouble $win.dz
            $terms.Add("if(between(it,$t0s,$t3s),if(lt(it,$t1s),${dzs}*(0.5-0.5*cos(PI*(it-$t0s)/$dIns)),if(lt(it,$t2s),${dzs},${dzs}*(1-(0.5-0.5*cos(PI*(it-$t2s)/$dOuts))))),0)")
        }
        $zExpr = "1+" + ($terms -join "+")

        # Anchor defaults to last window, selecting matching active window left-to-right
        $axExpr = Format-InvariantDouble $normalized[-1].ax
        $ayExpr = Format-InvariantDouble $normalized[-1].ay
        for ($i = $normalized.Count - 2; $i -ge 0; $i--) {
            $w = $normalized[$i]
            $cut = Format-InvariantDouble (($w.t3 + $normalized[$i + 1].t0) / 2.0)
            $axs = Format-InvariantDouble $w.ax
            $ays = Format-InvariantDouble $w.ay
            $axExpr = "if(lt(it,$cut),$axs,$axExpr)"
            $ayExpr = "if(lt(it,$cut),$ays,$ayExpr)"
        }
    }

    $upW = $OutWidth * 2
    $upH = $OutHeight * 2
    $xExpr = "(iw-iw/zoom)*($axExpr)"
    $yExpr = "(ih-ih/zoom)*($ayExpr)"

    return "[$InputPad]scale=${upW}:${upH}:flags=lanczos,zoompan=z='${zExpr}':x='${xExpr}':y='${yExpr}':d=1:s=${OutWidth}x${OutHeight}:fps=${Fps},cas=0.20[$OutputPad]"
}
