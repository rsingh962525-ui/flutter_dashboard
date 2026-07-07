# Flutter Dashboard

A modern, fully responsive office dashboard built with Flutter. Designed to work seamlessly across mobile, tablet, and web platforms.

## Features

✨ **Responsive Design** - Optimized for all screen sizes (mobile, tablet, desktop)
📊 **Interactive Charts** - Performance visualization with beautiful line charts
🎨 **Modern UI** - Dark theme with gradient accents
👥 **Employee Management** - Birthday and anniversary tracking
📈 **Project Tracking** - AI projects and ranking visualization
⚙️ **Navigation** - Intuitive sidebar with multiple sections

## Getting Started

### Prerequisites

- Flutter SDK (version 3.0.0 or higher)
- Dart SDK (comes with Flutter)
- A code editor (VS Code, Android Studio, or IntelliJ)

### Installation

1. **Clone or navigate to the project directory:**
```bash
cd FLutter_Dashboard
```

2. **Get dependencies:**
```bash
flutter pub get
```

3. **Run the application:**
```bash
flutter run -d chrome  # For web
flutter run -d android # For Android emulator
flutter run -d ios     # For iOS simulator
```

## Project Structure

```
lib/
├── main.dart                      # App entry point
├── screens/
│   └── dashboard_screen.dart     # Main dashboard screen
└── widgets/
    ├── sidebar.dart              # Navigation sidebar
    ├── dashboard_content.dart    # Main content layout
    ├── top_bar.dart             # Top navigation bar
    ├── top_ranking_project.dart # Project ranking card
    ├── ai_projects_section.dart # AI projects grid
    ├── birthday_anniversary.dart # Calendar and celebrations
    └── performance_chart.dart   # Performance line chart
```

## Deployment

### Deploy to Vercel (Web)

1. **Build for web:**
```bash
flutter build web --release
```

2. **Install Vercel CLI:**
```bash
npm install -g vercel
```

3. **Deploy:**
```bash
vercel --prod
```

### Deploy to Firebase (Web & Mobile)

1. **Install Firebase CLI:**
```bash
npm install -g firebase-tools
```

2. **Login to Firebase:**
```bash
firebase login
```

3. **Initialize Firebase:**
```bash
firebase init hosting
```

4. **Build and deploy:**
```bash
flutter build web --release
firebase deploy
```

### Deploy Android App

```bash
flutter build apk --release
# or
flutter build appbundle --release
```

### Deploy iOS App

```bash
flutter build ios --release
```

## Key Dependencies

- **cupertino_icons**: iOS-style icons
- **google_fonts**: Beautiful typography
- **fl_chart**: Interactive charts
- **intl**: Internationalization support
- **provider**: State management
- **responsive_framework**: Responsive design utilities

## Responsive Breakpoints

- **Mobile**: < 768px (single column layout)
- **Tablet**: 768px - 1024px (optimized grid)
- **Desktop**: > 1024px (full dashboard layout)

## Color Scheme

- **Primary Purple**: #7C3AED
- **Secondary Pink**: #EC4899
- **Dark Background**: #0F0F1E
- **Card Background**: #1F1F2E
- **Sidebar Background**: #1A1A2E
- **Text Primary**: #FFFFFF
- **Text Secondary**: #888888

## Customization

### Changing Colors

Edit the color values in each widget file to match your brand:
```dart
const Color(0xFF7C3AED) // Primary Purple
const Color(0xFFEC4899) // Secondary Pink
```

### Adding New Features

1. Create new widgets in `lib/widgets/`
2. Import and add to `dashboard_content.dart`
3. Update the responsive layout as needed

## Browser Support (Web)

- Chrome (recommended)
- Firefox
- Safari
- Edge

## Performance Tips

- Run `flutter run -v` for debug info
- Use `flutter analyze` to check for issues
- Build with `--release` flag for production

## Troubleshooting

### Build Issues
```bash
flutter clean
flutter pub get
flutter pub cache clean
flutter pub get
```

### Hot Reload Issues
Press `r` to hot reload or `R` for full restart in the terminal running `flutter run`.

## License

This project is open source and available under the MIT License.

## Support

For issues or questions, please refer to the Flutter documentation:
- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Documentation](https://dart.dev/guides)

---

**Created with ❤️ by AdStacks**
