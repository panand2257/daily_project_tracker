param(
    [string]$Date = (Get-Date -Format 'yyyy-MM-dd'),
    [string]$Title = 'Daily',
    [switch]$Open
)

$root = $PSScriptRoot
$entriesDir = Join-Path $root 'entries'
if (-not (Test-Path $entriesDir)) {
    New-Item -ItemType Directory -Path $entriesDir | Out-Null
}

$target = Join-Path $entriesDir ($Date + '.md')

if (-not (Test-Path $target)) {
    $content = @"
# $Date — $Title

## Concepts
- 

## Language
- 

## Coding Tools
- 

## Papers
- 
"@
    Set-Content -Path $target -Value $content -Encoding UTF8
    Write-Host "Created $target"
} else {
    Write-Host "Entry already exists: $target"
}

if ($Open) {
    Start-Process $target | Out-Null
}


