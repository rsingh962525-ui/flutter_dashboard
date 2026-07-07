#!/bin/bash
# Flutter Dashboard - Firebase Deployment Script (Linux/macOS)

echo ""
echo "🚀 Flutter Dashboard - Firebase Deployment"
echo "============================================"
echo ""

# Check if Firebase CLI is installed
if ! command -v firebase &> /dev/null; then
    echo "❌ Firebase CLI is not installed!"
    echo ""
    echo "To install Firebase CLI:"
    echo "  npm install -g firebase-tools"
    echo ""
    echo "See FIREBASE_SETUP.md for detailed instructions."
    exit 1
fi

echo "✅ Firebase CLI found:"
firebase --version
echo ""

# Check if we're in the right directory
if [ ! -f "pubspec.yaml" ]; then
    echo "❌ pubspec.yaml not found. Run this script from the project root."
    exit 1
fi

echo "📦 Step 1: Getting Flutter dependencies..."
flutter pub get
if [ $? -ne 0 ]; then
    echo "❌ Failed to get dependencies"
    exit 1
fi
echo "✅ Dependencies installed!"
echo ""

echo "🏗️  Step 2: Building Flutter web app (release mode)..."
flutter build web --release
if [ $? -ne 0 ]; then
    echo "❌ Failed to build web app"
    exit 1
fi
echo "✅ Web build complete!"
echo ""

echo "🔐 Step 3: Checking Firebase login status..."
firebase projects:list > /dev/null 2>&1
if [ $? -ne 0 ]; then
    echo "⚠️  You need to login to Firebase first"
    echo ""
    echo "Running: firebase login"
    firebase login
    if [ $? -ne 0 ]; then
        echo "❌ Firebase login failed"
        exit 1
    fi
fi
echo "✅ Firebase authenticated!"
echo ""

echo "📋 Step 4: Checking Firebase configuration..."
if [ -f ".firebaserc" ]; then
    echo "✅ Firebase project already configured"
    echo ""
    cat .firebaserc
else
    echo "⚠️  Firebase not initialized in this project"
    echo ""
    echo "Running: firebase init hosting"
    firebase init hosting
    if [ $? -ne 0 ]; then
        echo "❌ Firebase initialization failed"
        exit 1
    fi
fi
echo ""

echo "🚀 Step 5: Deploying to Firebase..."
firebase deploy
if [ $? -ne 0 ]; then
    echo "❌ Deployment failed"
    exit 1
fi
echo "✅ Deployment complete!"
echo ""

echo "📊 Your dashboard is now live!"
echo ""
echo "To view your live site:"
firebase hosting:channel:list
echo ""
