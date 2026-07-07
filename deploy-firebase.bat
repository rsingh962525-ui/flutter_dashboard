@echo off
REM Flutter Dashboard - Firebase Deployment Script (Windows)
REM This script automates the Firebase deployment process

echo.
echo 🚀 Flutter Dashboard - Firebase Deployment
echo ============================================
echo.

setlocal enabledelayedexpansion

REM Check if Firebase CLI is installed
firebase --version >nul 2>&1
if errorlevel 1 (
    echo.
    echo ❌ Firebase CLI is not installed!
    echo.
    echo To install Firebase CLI:
    echo 1. Open Command Prompt as Administrator
    echo 2. Run: npm install -g firebase-tools
    echo 3. Verify with: firebase --version
    echo.
    echo See FIREBASE_SETUP.md for detailed instructions.
    pause
    exit /b 1
)

echo ✅ Firebase CLI found: 
firebase --version
echo.

REM Check if we're in the right directory
if not exist "pubspec.yaml" (
    echo ❌ pubspec.yaml not found. Please run this script from the project root.
    pause
    exit /b 1
)

echo 📦 Step 1: Getting Flutter dependencies...
call flutter pub get
if errorlevel 1 (
    echo ❌ Failed to get dependencies
    pause
    exit /b 1
)
echo ✅ Dependencies installed!
echo.

echo 🏗️  Step 2: Building Flutter web app (release mode)...
call flutter build web --release
if errorlevel 1 (
    echo ❌ Failed to build web app
    pause
    exit /b 1
)
echo ✅ Web build complete!
echo.

echo 🔐 Step 3: Checking Firebase login status...
firebase projects:list >nul 2>&1
if errorlevel 1 (
    echo ⚠️  You need to login to Firebase first
    echo.
    echo Running: firebase login
    call firebase login
    if errorlevel 1 (
        echo ❌ Firebase login failed
        pause
        exit /b 1
    )
)
echo ✅ Firebase authenticated!
echo.

echo 📋 Step 4: Checking Firebase configuration...
if exist ".firebaserc" (
    echo ✅ Firebase project already configured
    echo.
    type .firebaserc
) else (
    echo ⚠️  Firebase not initialized in this project
    echo.
    echo Running: firebase init hosting
    call firebase init hosting
    if errorlevel 1 (
        echo ❌ Firebase initialization failed
        pause
        exit /b 1
    )
)
echo.

echo 🚀 Step 5: Deploying to Firebase...
call firebase deploy
if errorlevel 1 (
    echo ❌ Deployment failed
    pause
    exit /b 1
)
echo ✅ Deployment complete!
echo.

echo 📊 Your dashboard is now live!
echo.
echo To view your live site:
firebase hosting:channel:list
echo.

pause
