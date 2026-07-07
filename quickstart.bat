@echo off
REM Flutter Dashboard - Quick Start Script (Windows)
REM This script sets up and runs the Flutter Dashboard

echo.
echo 🚀 Flutter Dashboard - Quick Start
echo ====================================
echo.

REM Check if Flutter is installed
where flutter >nul 2>nul
if errorlevel 1 (
    echo ❌ Flutter is not installed.
    echo Please install Flutter from https://flutter.dev/docs/get-started/install
    pause
    exit /b 1
)

echo ✅ Flutter found!
for /f "tokens=*" %%i in ('flutter --version') do echo %%i
echo.

REM Check if we're in the right directory
if not exist "pubspec.yaml" (
    echo ❌ pubspec.yaml not found. Please run this script from the project root.
    pause
    exit /b 1
)

echo 📦 Getting dependencies...
call flutter pub get

echo.
echo ✅ Dependencies installed successfully!
echo.

echo What would you like to do?
echo 1) Run on Chrome (Web)
echo 2) Run on Android Emulator
echo 3) Build for Web (Release)
echo 4) Analyze code
echo 5) Format code
echo 6) Clean project
echo.

set /p choice="Enter your choice (1-6): "

if "%choice%"=="1" (
    echo 🌐 Running on Chrome...
    call flutter run -d chrome
) else if "%choice%"=="2" (
    echo 📱 Running on Android...
    call flutter run -d android
) else if "%choice%"=="3" (
    echo 🏗️  Building for Web (Release)...
    call flutter build web --release
    echo ✅ Build complete! Output: build\web
) else if "%choice%"=="4" (
    echo 🔍 Analyzing code...
    call flutter analyze
) else if "%choice%"=="5" (
    echo 🎨 Formatting code...
    call dart format lib\
    echo ✅ Code formatted!
) else if "%choice%"=="6" (
    echo 🧹 Cleaning project...
    call flutter clean
    echo ✅ Project cleaned!
) else (
    echo ❌ Invalid choice
    pause
    exit /b 1
)

echo.
echo ✅ Done!
pause
