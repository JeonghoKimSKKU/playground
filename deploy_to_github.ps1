$ErrorActionPreference = "Stop"

$RepoUrl = "https://github.com/JeonghoKimSKKU/china-political-elites-db.git"

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
  Write-Host "Git is not installed or not in PATH."
  Write-Host "Install Git for Windows, then run this script again."
  exit 1
}

Set-Location $PSScriptRoot

if (-not (Test-Path ".git")) {
  git init
}

git branch -M main
git add .
git commit -m "Initial GitHub Pages site"

if (-not (git remote | Select-String -Pattern "^origin$")) {
  git remote add origin $RepoUrl
}

git push -u origin main

Write-Host ""
Write-Host "After pushing, enable GitHub Pages:"
Write-Host "Settings > Pages > Deploy from a branch > main / root"
Write-Host "URL: https://jeonghokimskku.github.io/china-political-elites-db/"
