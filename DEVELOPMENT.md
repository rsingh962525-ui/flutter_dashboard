# Flutter Dashboard - Development Guide

## 🔧 Development Workflow

### Setup Development Environment

1. **Install Flutter**
   ```bash
   # Windows
   # Download from https://flutter.dev/docs/get-started/install/windows
   
   # macOS
   brew install flutter
   
   # Linux
   # Follow https://flutter.dev/docs/get-started/install/linux
   ```

2. **Verify Installation**
   ```bash
   flutter doctor
   ```

3. **Clone the Repository**
   ```bash
   git clone <repository-url>
   cd FLutter_Dashboard
   ```

4. **Get Dependencies**
   ```bash
   flutter pub get
   ```

### Running Development Server

**Web (Chrome)**
```bash
flutter run -d chrome

# With verbose output for debugging
flutter run -d chrome -v

# With hot reload enabled (default)
# Press 'r' to hot reload
# Press 'R' for full restart
```

**Android**
```bash
flutter run -d android
```

**iOS**
```bash
flutter run -d ios
```

### Hot Reload & Hot Restart

- **Hot Reload (r)**: Updates code without losing app state - great for UI changes
- **Hot Restart (R)**: Full app restart - use when state management changes
- **Quit (q)**: Exit the running app

---

## 📁 Project Structure

```
lib/
├── main.dart                      # App entry point
├── screens/
│   └── dashboard_screen.dart     # Main dashboard screen
└── widgets/
    ├── sidebar.dart              # Sidebar navigation
    ├── dashboard_content.dart    # Main content layout
    ├── top_bar.dart             # Top bar with search
    ├── top_ranking_project.dart # Project ranking card
    ├── ai_projects_section.dart # AI projects grid
    ├── birthday_anniversary.dart # Calendar & celebrations
    └── performance_chart.dart   # Line chart

web/
├── index.html                     # Web entry point
├── manifest.json                  # PWA manifest
└── icons/                         # App icons

pubspec.yaml                       # Dependencies and metadata
firebase.json                      # Firebase config
vercel.json                        # Vercel config
```

---

## 🎨 Code Style Guide

### File Organization

```dart
// 1. Imports
import 'package:flutter/material.dart';
import 'relative/path.dart';

// 2. Exports (if any)
export 'child_file.dart';

// 3. Main class/widget
class MyWidget extends StatelessWidget {
  // ...
}
```

### Naming Conventions

```dart
// Classes: PascalCase
class DashboardScreen extends StatefulWidget {}

// Methods & variables: camelCase
void updateDashboard() {}
String userName = 'John';

// Constants: camelCase
const int maxRetries = 3;

// Private: _leadingUnderscore
void _privateMethod() {}
```

### Widget Structure

```dart
class MyWidget extends StatelessWidget {
  const MyWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      // Implementation
    );
  }
}
```

---

## 🔍 Debugging

### Enable Debug Output

```bash
# Run with verbose logging
flutter run -v

# Check logs
flutter logs
```

### Use DevTools

```bash
# Launch DevTools
flutter pub global activate devtools
flutter pub global run devtools

# Connect your app to DevTools
# Follow the printed URL in terminal
```

### Common Issues

**Issue: Hot reload not working**
```bash
# Solution: Use full restart
Press 'R' in terminal
```

**Issue: Dependency version conflict**
```bash
# Solution: Upgrade packages
flutter pub upgrade

# Or get latest compatible versions
flutter pub get
```

**Issue: Build cache issues**
```bash
# Solution: Clean build
flutter clean
flutter pub get
flutter run
```

---

## 📦 Adding Dependencies

1. **Add to pubspec.yaml:**
   ```yaml
   dependencies:
     package_name: ^version
   ```

2. **Run:**
   ```bash
   flutter pub get
   ```

3. **Import in code:**
   ```dart
   import 'package:package_name/package_name.dart';
   ```

### Common Dependencies

```yaml
# HTTP and networking
http: ^1.0.0
dio: ^5.0.0

# Local storage
hive: ^2.0.0
shared_preferences: ^2.0.0

# JSON serialization
json_serializable: ^6.0.0
built_value: ^8.0.0

# State management alternatives
riverpod: ^2.0.0
getx: ^4.0.0
bloc: ^8.0.0

# Testing
test: ^1.0.0
mockito: ^5.0.0
```

---

## 🧪 Testing

### Run Tests

```bash
# Run all tests
flutter test

# Run specific test
flutter test test/widgets/sidebar_test.dart

# Run with coverage
flutter test --coverage
```

### Write Tests

```dart
// test/widgets/sidebar_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_dashboard/widgets/sidebar.dart';

void main() {
  group('Sidebar Widget Tests', () {
    testWidgets('Sidebar renders correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Sidebar(
              selectedIndex: 0,
              onItemSelected: (_) {},
            ),
          ),
        ),
      );

      expect(find.byType(Sidebar), findsOneWidget);
    });
  });
}
```

---

## 🎯 Performance Tips

### Optimize Builds

```bash
# Build with profile mode (balanced)
flutter build web --profile

# Build with release mode (optimized)
flutter build web --release
```

### Code Optimization

```dart
// ✅ Good: Use const constructors
const Widget = MyWidget(child: Text('Hello'));

// ❌ Bad: Rebuilding unnecessarily
Widget = MyWidget(child: Text('Hello'));

// ✅ Good: Use immutable widgets
class ImmutableWidget extends StatelessWidget {
  final String data;
  const ImmutableWidget({required this.data});
}

// ❌ Bad: Mutable state in widget
class BadWidget extends StatefulWidget {
  String data = '';
}
```

### Widget Performance

```dart
// ✅ Use ListView.builder for large lists
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) => ItemWidget(items[index]),
)

// ❌ Avoid ListView with many children
ListView(
  children: items.map((e) => ItemWidget(e)).toList(),
)
```

---

## 📝 Code Analysis

### Run Analyzer

```bash
# Check for issues
flutter analyze

# Analyze specific file
dart analyze lib/main.dart
```

### Format Code

```bash
# Format all files
dart format lib/

# Format specific file
dart format lib/main.dart

# Check formatting without modifying
dart format --set-exit-if-changed lib/
```

---

## 🚀 Deployment Checklist

- [ ] Run `flutter analyze` - no errors
- [ ] Run `flutter test` - all tests pass
- [ ] Format code with `dart format lib/`
- [ ] Update version in `pubspec.yaml`
- [ ] Update `CHANGELOG.md`
- [ ] Test on actual devices/browsers
- [ ] Build release version
- [ ] Test release build locally
- [ ] Deploy to staging first
- [ ] Deploy to production

---

## 📚 Useful Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Documentation](https://dart.dev)
- [Material Design](https://material.io/design)
- [Flutter DevTools](https://dart.dev/tools/dart-devtools)
- [Pub.dev Packages](https://pub.dev)

---

## 🤝 Contributing

1. Create a feature branch: `git checkout -b feature/amazing-feature`
2. Make your changes
3. Run `flutter analyze` and `dart format lib/`
4. Commit: `git commit -m 'Add amazing feature'`
5. Push: `git push origin feature/amazing-feature`
6. Create a Pull Request

---

## 📞 Getting Help

- Check [Flutter Issues](https://github.com/flutter/flutter/issues)
- Ask on [Stack Overflow](https://stackoverflow.com/questions/tagged/flutter)
- Visit [Flutter Community](https://www.flutter.dev/community)

---

**Happy Coding! 🎉**
