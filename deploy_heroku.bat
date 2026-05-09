@echo off
echo 🚀 Deploying Predictive Maintenance System to Heroku...
echo.

echo 📦 Checking Heroku CLI...
heroku --version >nul 2>&1
if %errorlevel% neq 0 (
    echo ❌ Heroku CLI not found!
    echo Please install from: https://devcenter.heroku.com/articles/heroku-cli
    pause
    exit /b 1
)

echo ✅ Heroku CLI found
echo.

echo 🔐 Logging into Heroku...
heroku login
if %errorlevel% neq 0 (
    echo ❌ Login failed!
    pause
    exit /b 1
)

echo.

set /p appname="Enter your Heroku app name (or press Enter for auto-generated): "

if "%appname%"=="" (
    echo 🏗️ Creating Heroku app with auto-generated name...
    heroku create
) else (
    echo 🏗️ Creating Heroku app: %appname%
    heroku create %appname%
)

if %errorlevel% neq 0 (
    echo ❌ App creation failed!
    pause
    exit /b 1
)

echo.
echo 📤 Pushing code to Heroku...
git push heroku main

if %errorlevel% neq 0 (
    echo ❌ Deployment failed!
    pause
    exit /b 1
)

echo.
echo 🎉 Deployment successful!
echo 🌐 Opening your app in browser...
heroku open

echo.
echo 📋 Your app is now live! Access URLs:
heroku info

echo.
echo 🔑 Use this token for login: predictive_token_123
echo 📊 Dashboard: https://your-app-name.herokuapp.com/static/dashboard_enhanced.html
echo.

pause