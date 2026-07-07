# Flutter Dashboard - Deployment Guide

This guide will help you deploy the Flutter Dashboard to various platforms.

## 📋 Prerequisites

- Flutter SDK installed (version 3.0.0+)
- Dart SDK (comes with Flutter)
- Git installed
- Node.js and npm (for Vercel/Firebase deployment)

## 🚀 Quick Start

### 1. Get Dependencies

```bash
cd FLutter_Dashboard
flutter pub get
```

### 2. Run Locally

```bash
# For Web
flutter run -d chrome

# For Android
flutter run -d android

# For iOS
flutter run -d ios
```

---

## 🌐 Web Deployment Options

### Option 1: Deploy to Vercel (Recommended for Web)

**Advantages:**
- Free tier available
- Automatic deployments from Git
- Global CDN
- Easy to use

**Steps:**

1. **Push to GitHub:**
```bash
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin <your-repo-url>
git push -u origin main
```

2. **Connect to Vercel:**
   - Go to [vercel.com](https://vercel.com)
   - Click "New Project"
   - Import your GitHub repository
   - Select "Other" for framework
   - Build command: `flutter build web --release`
   - Output directory: `build/web`
   - Click Deploy

3. **Your app will be live at:** `https://<your-project>.vercel.app`

### Option 2: Deploy to Firebase Hosting

**Advantages:**
- Google infrastructure
- Free tier with generous limits
- Real-time database support
- Authentication support

**Steps:**

1. **Install Firebase CLI:**
```bash
npm install -g firebase-tools
```

2. **Login to Firebase:**
```bash
firebase login
```

3. **Initialize Firebase in your project:**
```bash
firebase init hosting
# Select your project
# Use 'build/web' as public directory
# Configure as single-page app: YES
```

4. **Build and Deploy:**
```bash
flutter build web --release
firebase deploy
```

5. **Your app will be live at:** `https://<project-id>.firebaseapp.com`

### Option 3: Deploy to GitHub Pages

**Steps:**

1. **Build for web:**
```bash
flutter build web --release --base-href=/FLutter_Dashboard/
```

2. **Copy build output:**
```bash
xcopy "build\web" "docs" /E /Y
# On Linux/Mac: cp -r build/web docs
```

3. **Push to GitHub:**
```bash
git add docs
git commit -m "Deploy to GitHub Pages"
git push
```

4. **Enable GitHub Pages:**
   - Go to repository Settings
   - Navigate to Pages
   - Select "Deploy from branch"
   - Select "main" branch and "docs" folder
   - Your app will be available at: `https://<username>.github.io/FLutter_Dashboard/`

---

## 📱 Mobile Deployment

### Deploy to Google Play Store (Android)

1. **Create Keystore:**
```bash
keytool -genkey -v -keystore C:\Users\YourName\key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias flutter_key
```

2. **Configure Release Signing:**
   Create/edit `android/key.properties`:
```properties
storePassword=<your-store-password>
keyPassword=<your-key-password>
keyAlias=flutter_key
storeFile=C:\\Users\\YourName\\key.jks
```

3. **Build Release APK/AAB:**
```bash
flutter build appbundle --release
```

4. **Upload to Google Play Console:**
   - Go to [play.google.com/console](https://play.google.com/console)
   - Create new app
   - Upload the .aab file
   - Fill in app details and submit for review

### Deploy to Apple App Store (iOS)

1. **Setup in Xcode:**
```bash
open ios/Runner.xcworkspace
```

2. **Build Release:**
```bash
flutter build ios --release
```

3. **Upload to App Store:**
   - Open in Xcode
   - Select "Product" → "Archive"
   - Click "Distribute App"
   - Select "App Store Connect"
   - Complete the upload process

---

## 🔧 Configuration

### Update App Name and Icons

**iOS/Android:**
Edit `pubspec.yaml` and run:
```bash
flutter pub global activate rename
rename_app:main --appName "Dashboard" --appBundleId com.company.dashboard
```

### Update Web App Icon

1. Replace `web/favicon.png` (32x32px)
2. Replace icons in `web/icons/`
3. Update `web/manifest.json` with your app details

---

## 📊 Environment-Specific Configs

### Development
```bash
flutter run --target=lib/main.dart -d chrome --debug
```

### Staging
```bash
flutter run --target=lib/main_staging.dart -d chrome --profile
```

### Production
```bash
flutter build web --release --target=lib/main.dart
```

---

## 🔍 Testing Before Deployment

1. **Run all tests:**
```bash
flutter test
```

2. **Check for issues:**
```bash
flutter analyze
```

3. **Format code:**
```bash
dart format lib/
```

4. **Test on multiple devices:**
```bash
# List available devices
flutter devices

# Run on specific device
flutter run -d <device-id>
```

---

## 📈 Performance Optimization

### For Web

1. **Build with release flag:**
```bash
flutter build web --release
```

2. **Enable compression:**
   - Vercel/Firebase handle this automatically

3. **Optimize images:**
   - Use appropriate image sizes
   - Use WebP format where possible

### For Mobile

1. **Enable Proguard (Android):**
   Edit `android/app/build.gradle`
```gradle
buildTypes {
    release {
        shrinkResources true
        minifyEnabled true
    }
}
```

2. **Optimize app size:**
```bash
flutter build apk --release --split-per-abi
```

---

## 🐛 Troubleshooting

### Web Build Issues
```bash
flutter clean
flutter pub cache clean
flutter pub get
flutter build web --release
```

### Flutter Version Issues
```bash
flutter upgrade
flutter channel stable
```

### Deployment Fails
- Check build logs: `flutter build web -v`
- Ensure all dependencies are installed
- Check disk space
- Update Flutter and Dart

---

## 📞 Support Links

- [Flutter Documentation](https://flutter.dev/docs)
- [Vercel Deployment Docs](https://vercel.com/docs)
- [Firebase Hosting Guide](https://firebase.google.com/docs/hosting)
- [Flutter Web Guide](https://flutter.dev/docs/get-started/web)

---

**Happy Deploying! 🚀**
