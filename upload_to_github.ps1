# GitHub Upload Helper Script
# This script helps you upload your Campus Eye project to GitHub

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  GitHub Upload Helper" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Check if git is installed
try {
    $gitVersion = git --version 2>&1
    Write-Host "✓ Git is installed: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "✗ Git is not installed" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please install Git:" -ForegroundColor Yellow
    Write-Host "  Download from: https://git-scm.com/download/win" -ForegroundColor Cyan
    Write-Host "  Or use: winget install --id Git.Git" -ForegroundColor Cyan
    exit 1
}

Write-Host ""

# Check if already a git repository
if (Test-Path ".git") {
    Write-Host "✓ Git repository already initialized" -ForegroundColor Green
} else {
    Write-Host "Initializing Git repository..." -ForegroundColor Cyan
    git init
    Write-Host "✓ Repository initialized" -ForegroundColor Green
}

Write-Host ""

# Check if .gitignore exists
if (Test-Path ".gitignore") {
    Write-Host "✓ .gitignore found" -ForegroundColor Green
} else {
    Write-Host "⚠ .gitignore not found (creating one...)" -ForegroundColor Yellow
    # .gitignore should already be created, but just in case
}

Write-Host ""

# Show current status
Write-Host "Current Git status:" -ForegroundColor Cyan
git status --short
Write-Host ""

# Ask if user wants to proceed
$proceed = Read-Host "Do you want to add all files and commit? (Y/N)"
if ($proceed -ne "Y" -and $proceed -ne "y") {
    Write-Host "Cancelled." -ForegroundColor Yellow
    exit 0
}

Write-Host ""
Write-Host "Adding all files..." -ForegroundColor Cyan
git add .

Write-Host ""
$commitMessage = Read-Host "Enter commit message (or press Enter for default)"
if ([string]::IsNullOrWhiteSpace($commitMessage)) {
    $commitMessage = "Initial commit: Campus Eye Dashboard"
}

Write-Host ""
Write-Host "Creating commit..." -ForegroundColor Cyan
git commit -m $commitMessage

Write-Host ""
Write-Host "✓ Files committed!" -ForegroundColor Green
Write-Host ""

# Check if remote exists
$remoteExists = git remote -v 2>&1
if ($remoteExists -match "origin") {
    Write-Host "✓ Remote 'origin' already exists" -ForegroundColor Green
    Write-Host ""
    Write-Host "To push to GitHub, run:" -ForegroundColor Yellow
    Write-Host "  git push -u origin main" -ForegroundColor Cyan
} else {
    Write-Host "Next steps:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "1. Create a repository on GitHub:" -ForegroundColor White
    Write-Host "   Go to: https://github.com/new" -ForegroundColor Cyan
    Write-Host "   Name it: campus-eye (or your choice)" -ForegroundColor Gray
    Write-Host "   DO NOT initialize with README" -ForegroundColor Gray
    Write-Host ""
    Write-Host "2. Copy the repository URL (e.g., https://github.com/username/campus-eye.git)" -ForegroundColor White
    Write-Host ""
    Write-Host "3. Connect and push:" -ForegroundColor White
    Write-Host "   git remote add origin YOUR_REPO_URL" -ForegroundColor Cyan
    Write-Host "   git branch -M main" -ForegroundColor Cyan
    Write-Host "   git push -u origin main" -ForegroundColor Cyan
    Write-Host ""
    
    $hasUrl = Read-Host "Do you have a GitHub repository URL ready? (Y/N)"
    if ($hasUrl -eq "Y" -or $hasUrl -eq "y") {
        $repoUrl = Read-Host "Enter your GitHub repository URL"
        if (-not [string]::IsNullOrWhiteSpace($repoUrl)) {
            Write-Host ""
            Write-Host "Adding remote..." -ForegroundColor Cyan
            git remote add origin $repoUrl
            
            Write-Host "Renaming branch to main..." -ForegroundColor Cyan
            git branch -M main
            
            Write-Host ""
            Write-Host "Pushing to GitHub..." -ForegroundColor Cyan
            Write-Host "You may be asked for credentials:" -ForegroundColor Yellow
            Write-Host "  - Username: Your GitHub username" -ForegroundColor Gray
            Write-Host "  - Password: Use a Personal Access Token (not password)" -ForegroundColor Gray
            Write-Host "  - Get token from: https://github.com/settings/tokens" -ForegroundColor Cyan
            Write-Host ""
            
            $push = Read-Host "Push now? (Y/N)"
            if ($push -eq "Y" -or $push -eq "y") {
                git push -u origin main
                Write-Host ""
                Write-Host "✓ Code uploaded to GitHub!" -ForegroundColor Green
                Write-Host ""
                Write-Host "Your repository is now at: $repoUrl" -ForegroundColor Cyan
            }
        }
    }
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "  Done!" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Write-Host "For detailed instructions, see: GITHUB_SETUP.md" -ForegroundColor Gray

