#!/bin/bash

# Flutter Dashboard - Quick Start Script
# This script sets up and runs the Flutter Dashboard

echo "🚀 Flutter Dashboard - Quick Start"
echo "===================================="
echo ""

# Check if Flutter is installed
if ! command -v flutter &> /dev/null; then
    echo "❌ Flutter is not installed."
    echo "Please install Flutter from https://flutter.dev/docs/get-started/install"
    exit 1
fi

echo "✅ Flutter found: $(flutter --version)"
echo ""

# Check if we're in the right directory
if [ ! -f "pubspec.yaml" ]; then
    echo "❌ pubspec.yaml not found. Please run this script from the project root."
    exit 1
fi

echo "📦 Getting dependencies..."
flutter pub get

echo ""
echo "✅ Dependencies installed successfully!"
echo ""

# Ask user what they want to do
echo "What would you like to do?"
echo "1) Run on Chrome (Web)"
echo "2) Run on Android Emulator"
echo "3) Run on iOS Simulator"
echo "4) Build for Web (Release)"
echo "5) Analyze code"
echo "6) Format code"
echo ""
read -p "Enter your choice (1-6): " choice

case $choice in
    1)
        echo "🌐 Running on Chrome..."
        flutter run -d chrome
        ;;
    2)
        echo "📱 Running on Android..."
        flutter run -d android
        ;;
    3)
        echo "📱 Running on iOS..."
        flutter run -d ios
        ;;
    4)
        echo "🏗️  Building for Web (Release)..."
        flutter build web --release
        echo "✅ Build complete! Output: build/web"
        ;;
    5)
        echo "🔍 Analyzing code..."
        flutter analyze
        ;;
    6)
        echo "🎨 Formatting code..."
        dart format lib/
        echo "✅ Code formatted!"
        ;;
    *)
        echo "❌ Invalid choice"
        exit 1
        ;;
esac

echo ""
echo "✅ Done!"
