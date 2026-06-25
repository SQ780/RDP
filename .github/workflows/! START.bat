@echo off
echo Triggering RDP workflow via GitHub CLI...

gh workflow run main.yml --repo SQ780/https://github.com/SQ780/RDP

if %errorlevel% neq 0 (
    echo Failed to trigger workflow. Make sure you're logged in with: gh auth login
    pause
    exit /b 1
)

echo Workflow triggered successfully!
echo Check progress at: https://github.com/SQ780/RDP/actions
pause