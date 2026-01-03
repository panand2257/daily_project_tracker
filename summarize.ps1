param(
    [string]$OutputPath = (Join-Path $PSScriptRoot 'SUMMARY.md'),
    [switch]$Open
)

$root = $PSScriptRoot
$entriesDir = Join-Path $root 'entries'

if (-not (Test-Path $entriesDir)) {
    Write-Error "Entries directory not found at $entriesDir"
    exit 1
}

function Get-LearningItems {
    param([string]$Content)
    $pattern = "(?ms)^\#\#\s+Learning\s*\r?\n(.*?)(?=^\#\#\s+|\Z)"
    $m = [regex]::Match($Content, $pattern)
    if (-not $m.Success) { return @() }
    $block = $m.Groups[1].Value
    $lines = $block -split "`r?`n"
    $items = @()
    foreach ($ln in $lines) {
        $clean = ($ln -replace '^[\s\-\*\+]+','').Trim()
        if (-not [string]::IsNullOrWhiteSpace($clean)) {
            $items += $clean
        }
    }
    return $items
}

$files = Get-ChildItem -Path $entriesDir -Filter '*.md' | Sort-Object Name
$rows = New-Object System.Collections.Generic.List[object]

foreach ($f in $files) {
    $date = [System.IO.Path]::GetFileNameWithoutExtension($f.Name)
    $content = Get-Content -Raw $f.FullName
    $items = Get-LearningItems -Content $content
    foreach ($it in $items) {
        $rows.Add([PSCustomObject]@{ Date = $date; Learned = $it })
    }
}

$lines = New-Object System.Collections.Generic.List[string]
$lines.Add('### Learning Summary')
$lines.Add('')
$lines.Add("Generated: " + (Get-Date -Format 'yyyy-MM-dd HH:mm'))
$lines.Add('')

if ($rows.Count -eq 0) {
    $lines.Add('_No learning items found._')
} else {
    $lines.Add('| Date | Learned |')
    $lines.Add('|------|---------|')
    foreach ($row in $rows) {
        $learnedEscaped = $row.Learned -replace '\|','\|'
        $lines.Add("| $($row.Date) | $learnedEscaped |")
    }
}

Set-Content -Path $OutputPath -Value $lines -Encoding UTF8
Write-Host "Wrote summary: $OutputPath"

if ($Open) {
    Start-Process $OutputPath | Out-Null
}


