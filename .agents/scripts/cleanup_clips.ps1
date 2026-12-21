[CmdletBinding()]
param(
    [int]$ClipMaxAgeHours = 24,
    [int]$ScratchMaxAgeHours = 2,
    [string[]]$PostedNames = @(),
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"
$ProjectRoot = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$RawDir = Join-Path $ProjectRoot "Raw Video"
$RendersDir = Join-Path $ProjectRoot "renders"
$PostedLog = Join-Path $ProjectRoot "brand\posted_log.md"
$BrainRoot = Join-Path $env:USERPROFILE ".gemini\antigravity\brain"

$nowUtc = [DateTime]::UtcNow
$clipCutoff = $nowUtc.AddHours(-$ClipMaxAgeHours)
$scratchCutoff = $nowUtc.AddHours(-$ScratchMaxAgeHours)

$deleted = New-Object System.Collections.Generic.List[string]
$protected = New-Object System.Collections.Generic.List[string]
[long]$bytesFreed = 0

function Get-EffectiveTimestampUtc {
    param([System.IO.FileSystemInfo]$Item)
    if ($Item.CreationTimeUtc -gt $Item.LastWriteTimeUtc) { return $Item.CreationTimeUtc }
    return $Item.LastWriteTimeUtc
}

function Should-DeleteByName {
    param([string]$Name)
    if (-not $PostedNames -or $PostedNames.Count -eq 0) { return $false }
    foreach ($entry in $PostedNames) {
        foreach ($p in ($entry -split ',')) {
            $trimmed = $p.Trim()
            if (-not [string]::IsNullOrWhiteSpace($trimmed) -and $Name -like "*$trimmed*") {
                return $true
            }
        }
    }
    return $false
}

foreach ($dir in @($RawDir, $RendersDir)) {
    if (-not (Test-Path $dir)) { continue }
    $folderName = Split-Path -Leaf $dir
    foreach ($file in (Get-ChildItem -Path $dir -File | Where-Object { $_.Name -notin @('.keep', '.gitkeep') })) {
        $ts = Get-EffectiveTimestampUtc -Item $file
        $ageHrs = [math]::Round(($nowUtc - $ts).TotalHours, 1)
        $forceByPostedName = Should-DeleteByName -Name $file.Name
        if ($forceByPostedName -or ($ts -lt $clipCutoff)) {
            $bytesFreed += $file.Length
            $tag = if ($forceByPostedName) { "marked posted" } else { "age ${ageHrs}h > ${ClipMaxAgeHours}h" }
            $deleted.Add("$folderName/$($file.Name) ($([math]::Round($file.Length/1MB,1)) MB, $tag)")
            if (-not $DryRun) {
                Remove-Item -LiteralPath $file.FullName -Force
            }
        } else {
            $protected.Add("$folderName/$($file.Name) ($([math]::Round($file.Length/1MB,1)) MB, age ${ageHrs}h < ${ClipMaxAgeHours}h)")
        }
    }
}

if (Test-Path $BrainRoot -ErrorAction SilentlyContinue) {
    foreach ($convDir in (Get-ChildItem -Path $BrainRoot -Directory -ErrorAction SilentlyContinue)) {
        try {
            $scratchDir = Join-Path $convDir.FullName "scratch"
            if (-not (Test-Path $scratchDir -ErrorAction SilentlyContinue)) { continue }
            $editDirs = Get-ChildItem -Path $scratchDir -Directory -Filter "edit*" -ErrorAction SilentlyContinue
        } catch {
            continue
        }
        foreach ($editDir in $editDirs) {
            $files = Get-ChildItem -Path $editDir.FullName -Recurse -File -ErrorAction SilentlyContinue
            if (-not $files) {
                $dirTs = Get-EffectiveTimestampUtc -Item $editDir
                if ($dirTs -lt $scratchCutoff) {
                    $deleted.Add("scratch/$($editDir.Name) (0 MB, empty)")
                    if (-not $DryRun) { Remove-Item -LiteralPath $editDir.FullName -Recurse -Force }
                }
                continue
            }
            $newest = ($files | ForEach-Object { Get-EffectiveTimestampUtc -Item $_ } | Sort-Object -Descending | Select-Object -First 1)
            $ageHrs = [math]::Round(($nowUtc - $newest).TotalHours, 1)
            $dirBytes = ($files | Measure-Object Length -Sum).Sum
            if ($newest -lt $scratchCutoff) {
                $bytesFreed += $dirBytes
                $deleted.Add("scratch/$($editDir.Name) ($([math]::Round($dirBytes/1MB,1)) MB, age ${ageHrs}h > ${ScratchMaxAgeHours}h)")
                if (-not $DryRun) {
                    Remove-Item -LiteralPath $editDir.FullName -Recurse -Force
                }
            } else {
                $protected.Add("scratch/$($editDir.Name) ($([math]::Round($dirBytes/1MB,1)) MB, age ${ageHrs}h < ${ScratchMaxAgeHours}h)")
            }
        }
    }
}

if (-not $DryRun -and $deleted.Count -gt 0 -and (Test-Path $PostedLog)) {
    $stamp = (Get-Date).ToString("yyyy-MM-dd HH:mm")
    $clipEntries = $deleted | Where-Object { $_ -like "Raw Video/*" -or $_ -like "renders/*" }
    if ($clipEntries.Count -gt 0) {
        Add-Content -Path $PostedLog -Value "- ``$stamp`` | auto-cleaned: $($clipEntries -join '; ')"
    }
}

Write-Output "=== CLEANUP SUMMARY (DryRun=$DryRun) ==="
Write-Output ("Space {0}: {1:N1} MB" -f $(if ($DryRun) { "to free" } else { "freed" }), ($bytesFreed / 1MB))
Write-Output "DELETED ($($deleted.Count)):"
if ($deleted.Count -eq 0) { Write-Output "  (none)" } else { $deleted | ForEach-Object { Write-Output "  - $_" } }
Write-Output "PROTECTED / KEPT ($($protected.Count)):"
if ($protected.Count -eq 0) { Write-Output "  (none)" } else { $protected | ForEach-Object { Write-Output "  - $_" } }
