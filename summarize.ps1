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

function Get-SectionItems {
    param([string]$Content, [string]$SectionName)
    $pattern = "(?ms)^\#\#\s+$([regex]::Escape($SectionName))\s*\r?\n(.*?)(?=^\#\#\s+|\Z)"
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
    $concepts = Get-SectionItems -Content $content -SectionName 'Concepts'
    $language = Get-SectionItems -Content $content -SectionName 'Language'
    $tools = Get-SectionItems -Content $content -SectionName 'Coding Tools'
    $papers = Get-SectionItems -Content $content -SectionName 'Papers'
    $rows.Add([PSCustomObject]@{
        Date = $date
        Concepts = $concepts
        Language = $language
        CodingTools = $tools
        Papers = $papers
    })
}

$lines = New-Object System.Collections.Generic.List[string]
$lines.Add('### Summary')
$lines.Add('')
$lines.Add("Generated: " + (Get-Date -Format 'yyyy-MM-dd HH:mm'))
$lines.Add('')

if ($rows.Count -eq 0) {
    $lines.Add('_No entries found._')
} else {
    $lines.Add('| Date | Concepts | Language | Coding Tools | Papers |')
    $lines.Add('|------|----------|----------|--------------|--------|')
    foreach ($row in $rows) {
        function JoinCell([string[]]$arr) {
            if (-not $arr -or $arr.Count -eq 0) { return '' }
            $joined = ($arr | ForEach-Object { $_ -replace '\|','\|' }) -join '<br>'
            return $joined
        }
        $c = JoinCell $row.Concepts
        $l = JoinCell $row.Language
        $t = JoinCell $row.CodingTools
        $p = JoinCell $row.Papers
        $lines.Add("| $($row.Date) | $c | $l | $t | $p |")
    }
}

Set-Content -Path $OutputPath -Value $lines -Encoding UTF8
Write-Host "Wrote summary: $OutputPath"

if ($Open) {
    Start-Process $OutputPath | Out-Null
}


