[CmdletBinding()]
param(
    [string]$Message = "",
    [string]$Branch = "main",
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"
$ProjectRoot = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$GitDir = Join-Path $ProjectRoot ".git"
$SyncLog = Join-Path $GitDir "sync_github.log"

$env:GIT_TERMINAL_PROMPT = "0"
$env:GCM_INTERACTIVE = "never"

function Write-SyncLog {
    param([string]$Line)
    $entry = "[{0}] {1}" -f (Get-Date).ToString("yyyy-MM-dd HH:mm:ss"), $Line
    Write-Output $entry
    if (Test-Path $GitDir) {
        Add-Content -Path $SyncLog -Value $entry -ErrorAction SilentlyContinue
    }
}

function Invoke-GitChecked {
    param([string[]]$GitArgs)
    $prevEap = $ErrorActionPreference
    $ErrorActionPreference = "Continue"
    try {
        $out = & git @GitArgs 2>&1
        $code = $LASTEXITCODE
    }
    finally {
        $ErrorActionPreference = $prevEap
    }
    if ($code -ne 0) {
        $detail = ($out | Out-String).Trim()
        throw "git $($GitArgs -join ' ') failed (exit $code): $detail"
    }
    return $out
}

function Get-DefaultCommitMessage {
    param([string[]]$Files)
    if (-not $Files -or $Files.Count -eq 0) {
        return "chore: workspace update ($(Get-Date -Format 'yyyy-MM-dd HH:mm'))"
    }
    $areas = New-Object System.Collections.Generic.List[string]
    if ($Files | Where-Object { $_ -like "brand/posted_log.md" -or $_ -like "brand/daily_schedule.md" }) { $areas.Add("schedule/logs") }
    if ($Files | Where-Object { $_ -like "brand/design*" -or $_ -like "brand/about_me/*" -or $_ -like "brand/growth*" -or $_ -like "brand/roobet*" }) { $areas.Add("brand rules") }
    if ($Files | Where-Object { $_ -like ".agents/*" }) { $areas.Add("scripts/skills") }
    if ($Files | Where-Object { $_ -like "CLAUDE.md" -or $_ -like "README.md" -or $_ -like ".gitignore" }) { $areas.Add("project config") }
    $label = if ($areas.Count -gt 0) { ($areas | Select-Object -Unique) -join ", " } else { "workspace files" }
    $preview = ($Files | ForEach-Object { Split-Path -Leaf $_ } | Select-Object -First 3) -join ", "
    $extra = if ($Files.Count -gt 3) { " (+$($Files.Count - 3) more)" } else { "" }
    return "chore: update $label - $preview$extra ($(Get-Date -Format 'yyyy-MM-dd'))"
}

Push-Location $ProjectRoot
try {
    if (-not (Test-Path $GitDir)) {
        throw "Not a git repository: $ProjectRoot"
    }

    Invoke-GitChecked @("add", "-A") | Out-Null

    $stagedRaw = & git diff --cached --name-only
    if ($LASTEXITCODE -ne 0) { throw "Failed to inspect staged files." }
    $staged = @($stagedRaw | Where-Object { -not [string]::IsNullOrWhiteSpace($_) })

    $blockedPattern = '(\.(mp4|mov|mkv|avi|webm|wav|mp3|m4a)$|^(Raw Video|renders)/(?!\.keep$)|^(share|history)/|^\.env$)'
    $blocked = @($staged | Where-Object { $_ -match $blockedPattern })
    if ($blocked.Count -gt 0) {
        & git reset HEAD --quiet
        throw "Safety abort: blocked unallowed paths from commit: $($blocked -join ', ')"
    }

    if ($DryRun) {
        $aheadCount = (& git rev-list --count "origin/$Branch..HEAD" 2>$null)
        Write-SyncLog "DryRun=True | staged=$($staged.Count) | unpushed_commits=$aheadCount"
        if ($staged.Count -gt 0) {
            $staged | ForEach-Object { Write-Output "  staged: $_" }
        }
        return
    }

    if ($staged.Count -gt 0) {
        $commitMsg = if ([string]::IsNullOrWhiteSpace($Message)) { Get-DefaultCommitMessage -Files $staged } else { $Message.Trim() }
        Invoke-GitChecked @("commit", "-m", $commitMsg) | Out-Null
        Write-SyncLog "Committed ($($staged.Count) files): $commitMsg"
    } else {
        Write-SyncLog "No new workspace changes to commit."
    }

    Invoke-GitChecked @("fetch", "origin", $Branch) | Out-Null
    $countsRaw = (Invoke-GitChecked @("rev-list", "--left-right", "--count", "origin/$Branch...HEAD") | Out-String).Trim()
    $parts = $countsRaw -split '\s+'
    $behind = [int]$parts[0]
    $ahead = [int]$parts[1]

    if ($behind -gt 0) {
        try {
            Invoke-GitChecked @("rebase", "origin/$Branch") | Out-Null
            Write-SyncLog "Rebased local $Branch onto origin/$Branch ($behind behind)."
        } catch {
            & git rebase --abort 2>$null
            throw $_
        }
        $ahead = [int]((Invoke-GitChecked @("rev-list", "--count", "origin/$Branch...HEAD") | Out-String).Trim())
    }

    if ($ahead -gt 0) {
        Invoke-GitChecked @("push", "-u", "origin", $Branch) | Out-Null
        $headSha = (Invoke-GitChecked @("rev-parse", "--short", "HEAD") | Out-String).Trim()
        Write-SyncLog "Pushed $ahead commit(s) to origin/$Branch ($headSha)."
    } else {
        Write-SyncLog "Already up to date with origin/$Branch."
    }
}
catch {
    Write-SyncLog "ERROR: $($_.Exception.Message)"
    throw
}
finally {
    Pop-Location
}
