# Run this AFTER: gh auth login
# Creates repo bugbust3r-1.5 on GitHub and pushes this project.

$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

# Create the repo on GitHub (public) and set origin, then push
gh repo create bugbust3r-1.5 --public --source=. --remote=origin --push

Write-Host "Done. Repo: https://github.com/$(gh api user -q .login)/bugbust3r-1.5"
Write-Host "If you see your username above, open that URL to view the repo."
