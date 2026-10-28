<#
  Build the site and publish it to https://mialunachen.github.io

  Run from this folder (in PowerShell or Command Prompt):
    .\deploy "Describe what you changed"

  What it does:
    1. Builds the site with Hugo into public/ (which is the mialunachen.github.io repo)
    2. Commits + pushes public/  -> updates the live website
    3. Commits + pushes this source folder -> backs up your Markdown, images and layouts to the blog repo
#>
param(
    [Parameter(Position = 0)]
    [string]$Message = "Update site $(Get-Date -Format 'yyyy-MM-dd HH:mm')"
)

$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot

function Invoke-Git {
    git @args
    if ($LASTEXITCODE -ne 0) { throw "git $($args -join ' ') failed." }
}

# public/ only ever holds generated output, so always start it from the live version on GitHub.
Write-Host "Syncing public/ with the live site..." -ForegroundColor Cyan
Invoke-Git -C public fetch origin main
Invoke-Git -C public checkout -q -f -B main origin/main

Write-Host "Building site..." -ForegroundColor Cyan
hugo --cleanDestinationDir
if ($LASTEXITCODE -ne 0) { throw "Hugo build failed - nothing was published." }

Write-Host "Publishing website (mialunachen.github.io)..." -ForegroundColor Cyan
Invoke-Git -C public add -A
git -C public diff --cached --quiet
if ($LASTEXITCODE -ne 0) {
    Invoke-Git -C public commit -q -m $Message
    Invoke-Git -C public push origin main
} else {
    Write-Host "  (no changes to the built site)"
}

Write-Host "Backing up source (blog repo)..." -ForegroundColor Cyan
Invoke-Git add -A
git diff --cached --quiet
if ($LASTEXITCODE -ne 0) {
    Invoke-Git commit -q -m $Message
}
Invoke-Git push origin main

Write-Host "Done! The live site updates within a minute or two: https://mialunachen.github.io" -ForegroundColor Green
