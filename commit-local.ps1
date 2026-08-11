# PowerShell script to init git and commit the file (run locally where git is installed)
cd (Split-Path -Path $MyInvocation.MyCommand.Definition -Parent)
if (-not (Get-Command git -ErrorAction SilentlyContinue)) { Write-Error 'git not found. Install Git and rerun this script.' ; exit 1 }
git init
git add finance_dashboard.xlsx
git commit -m "Add finance dashboard" -m "Co-authored-by: Copilot <223556219+Copilot@users.noreply.github.com>"
