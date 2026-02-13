@echo off
    echo 🎵 SecondLife DJ Stream Manager - GitHub Setup
    echo ==============================================
    echo.
    
    REM Check if Git is installed
    git --version >nul 2>&1
    if errorlevel 1 (
        echo ❌ Git is not installed. Please install Git first:
        echo    Download from: https://git-scm.com/download/win
        pause
        exit /b 1
    )
    
    echo ✅ Git is installed
    echo.
    
    REM Configure Git if needed
    for /f "tokens=*" %%a in ('git config --global user.name') do set git_name=%%a
    if "%git_name%"=="" (
        echo 📝 Git is not configured. Let's set it up:
        set /p git_name="Enter your name: "
        set /p git_email="Enter your email: "
        git config --global user.name "%git_name%"
        git config --global user.email "%git_email%"
        echo ✅ Git configured
    ) else (
        echo ✅ Git already configured as: %git_name%
    )
    
    echo.
    echo 📂 Project Structure:
    echo    backend/       - Server code
    echo    frontend/      - HTML/CSS/JS files
    echo.
    
    REM Prompt for GitHub repository URL
    set /p repo_url="Enter your GitHub repository URL: "
    
    REM Initialize Git if not already initialized
    if not exist ".git" (
        echo.
        echo 🔧 Initializing Git repository...
        git init
        echo ✅ Git initialized
    ) else (
        echo ✅ Git repository already exists
    )
    
    REM Add all files
    echo.
    echo 📦 Adding files to Git...
    git add .
    echo ✅ Files added
    
    REM Create initial commit
    echo.
    echo 💾 Creating initial commit...
    git commit -m "Initial commit: SecondLife DJ Stream Manager"
    echo ✅ Commit created
    
    REM Add remote repository
    echo.
    echo 🔗 Adding remote repository...
    git remote add origin "%repo_url%" 2>nul || git remote set-url origin "%repo_url%"
    echo ✅ Remote added
    
    REM Push to GitHub
    echo.
    echo 🚀 Pushing to GitHub...
    git branch -M main
    git push -u origin main
    
    if errorlevel 1 (
        echo.
        echo ❌ Push failed. Please check:
        echo    - Repository URL is correct
        echo    - You have permission to push
        echo    - Your GitHub credentials are set up
        echo.
        echo Manual push command:
        echo    git push -u origin main
        pause
        exit /b 1
    )
    
    echo.
    echo ✅ Successfully pushed to GitHub!
    echo.
    echo 🎉 Next Steps:
    echo    1. Visit your repository: %repo_url%
    echo    2. Set up deployment (see GITHUB_DEPLOYMENT_GUIDE.md)
    echo    3. Configure environment variables on your hosting platform
    echo    4. Change default admin password after first login!
    echo.
    pause
    