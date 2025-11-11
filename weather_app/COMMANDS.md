# 🎮 Command Reference Guide

## Quick Commands

### Run the App
```powershell
cd c:\WeatherApp\weather_app
flutter run
```

### Specific Devices
```powershell
# List connected devices
flutter devices

# Run on specific emulator
flutter run -d emulator-5554

# Run on specific physical device
flutter run -d <device_id>
```

### Build & Clean
```powershell
# Clean all build artifacts
flutter clean

# Get/update dependencies
flutter pub get

# Update all packages
flutter pub upgrade

# Analyze code for issues
flutter analyze

# Run tests
flutter test
```

### Build APK (for submission)
```powershell
# Debug APK
flutter build apk

# Release APK
flutter build apk --release

# APK location: build/app/outputs/flutter-apk/
```

---

## Detailed Commands

### Development Workflow

```powershell
# 1. Initial setup
cd c:\WeatherApp\weather_app
flutter pub get

# 2. Run with verbose output (for debugging)
flutter run -v

# 3. Run with specific flags
flutter run --debug              # Debug mode (default)
flutter run --profile            # Profile mode (performance testing)
flutter run --release            # Release mode

# 4. Keep app running and hot reload on changes
flutter run
# Then press 'r' to hot reload
# Press 'R' to hot restart
# Press 'q' to quit
```

### Code Quality

```powershell
# Check for lint issues
flutter analyze

# Format code (Dart style)
dart format lib/

# Fix common issues automatically
dart fix --apply

# Run static analysis in detail
flutter analyze --verbose
```

### Testing

```powershell
# Run all tests
flutter test

# Run specific test file
flutter test test/widget_test.dart

# Run with coverage
flutter test --coverage

# Watch for changes and rerun
flutter test --watch
```

### Dependencies

```powershell
# Check for outdated packages
flutter pub outdated

# Upgrade to latest versions
flutter pub upgrade

# Get specific version of package
flutter pub add package_name:^1.2.0

# Remove package
flutter pub remove package_name

# Upgrade specific package
flutter pub upgrade package_name
```

---

## Troubleshooting Commands

### When App Won't Start

```powershell
# Option 1: Clean rebuild
flutter clean
flutter pub get
flutter run

# Option 2: Clear derived data
Remove-Item -Recurse -Force build/

# Option 3: Check Flutter setup
flutter doctor

# Option 4: Update Flutter
flutter upgrade

# Option 5: Check emulator
adb devices              # List Android devices
adb kill-server          # Kill ADB server
adb start-server         # Restart ADB server
```

### Emulator Issues

```powershell
# List all emulators
emulator -list-avds

# Start specific emulator
emulator -avd emulator-5554

# Kill all emulator instances
adb emu kill

# Clear app data
adb shell pm clear com.example.weather_app

# Uninstall app
adb uninstall com.example.weather_app
```

### Network Issues

```powershell
# Check internet connectivity in emulator
adb shell ping 8.8.8.8

# Set DNS in emulator
adb shell settings put global dns1 8.8.8.8
adb shell settings put global dns2 8.8.4.4

# Check open ports
netstat -an | findstr LISTENING
```

---

## IDE Integration (VS Code)

### Keyboard Shortcuts
```
Ctrl + Shift + P     Open Command Palette
F5                   Start Debugging
Ctrl + Shift + F5    Run without debugging
Ctrl + Alt + E       Open DevTools
Shift + Ctrl + D     Show Debug panel
```

### Command Palette Commands
```
Flutter: Run
Flutter: Hot Reload
Flutter: Hot Restart
Flutter: Open DevTools
Flutter: Create New Project
Flutter: Doctor
Flutter: Change Device
```

---

## File Locations

### Important Paths
```
App Code:
  c:\WeatherApp\weather_app\lib\main.dart

Configuration:
  c:\WeatherApp\weather_app\pubspec.yaml

Tests:
  c:\WeatherApp\weather_app\test\widget_test.dart

Android:
  c:\WeatherApp\weather_app\android\app\build.gradle.kts
  c:\WeatherApp\weather_app\android\app\src\main\AndroidManifest.xml

iOS:
  c:\WeatherApp\weather_app\ios\Runner\Info.plist

Build Output:
  c:\WeatherApp\weather_app\build\
  c:\WeatherApp\weather_app\build\app\outputs\

Cache/Shared Preferences:
  (Stored in device)
  Android: /data/data/com.example.weather_app/shared_prefs/
  iOS: Library/Preferences/
```

---

## Git Commands (If Version Control)

```powershell
# Initialize repository
git init

# Add all files
git add .

# Commit
git commit -m "Initial weather app"

# View history
git log --oneline

# Create branch
git branch feature/offline-cache

# Switch branch
git checkout feature/offline-cache

# Merge branch
git merge feature/offline-cache

# Push to remote
git push origin main
```

---

## Building for Submission

### Create APK for Android

```powershell
# Navigate to project
cd c:\WeatherApp\weather_app

# Build release APK
flutter build apk --release

# Output location:
# build\app\outputs\flutter-apk\app-release.apk
```

### Create Project ZIP

```powershell
# Using PowerShell
cd c:\WeatherApp
Compress-Archive -Path weather_app -DestinationPath project_224216V.zip

# Or use Windows Explorer:
# Right-click weather_app folder
# Send to > Compressed (zipped) folder
# Rename to project_224216V.zip
```

---

## Debugging Tools

### Flutter DevTools

```powershell
# Open DevTools in browser
flutter pub global activate devtools
devtools

# Or run from within app
flutter run
# Then press 'd' to open DevTools
```

### Logging

```dart
// In code
print('Debug: $variable');
debugPrint('Debug: $variable');  // Better for large output
```

```powershell
# View logs
flutter logs

# Filter logs
flutter logs | findstr "TAG_NAME"
```

### Breakpoint Debugging

```
1. Set breakpoint in VS Code (click left margin)
2. Press F5 to start debugging
3. App will pause at breakpoint
4. Inspect variables in Debug panel
```

---

## Performance Testing

```powershell
# Run in profile mode (performance optimized)
flutter run --profile

# Use DevTools Performance tab to analyze:
# - Frame rendering time
# - Memory usage
# - CPU usage
```

---

## Documentation Commands

```powershell
# Generate API documentation
dartdoc

# View documentation
# Open doc\api\index.html in browser
```

---

## Package Management

### Add/Remove Packages

```powershell
# Add package with latest version
flutter pub add package_name

# Add specific version
flutter pub add package_name:^1.2.0

# Remove package
flutter pub remove package_name

# List all dependencies
flutter pub deps

# Show dependency tree
flutter pub deps --style=list
```

### Current Dependencies

```powershell
# View installed packages
flutter pub list

# Check for conflicts
flutter pub check

# Upgrade to latest compatible
flutter pub upgrade
```

---

## Platform-Specific Commands

### Android-Only

```powershell
# Build debug APK
flutter build apk

# Build release APK
flutter build apk --release

# Install on device
flutter install

# View Android logs
adb logcat

# Open Android Studio integration
flutter run --debug -v
```

### iOS-Only (macOS only)

```powershell
# Build for iOS
flutter build ios

# Install on device
flutter run -d <device_id>

# View iOS logs
log stream --predicate 'process == "Runner"'
```

---

## Useful One-Liners

```powershell
# Test, analyze, and format all at once
flutter test && flutter analyze && dart format lib/

# Build and show size analysis
flutter build apk --release && flutter pub global run app_size_analyzer build\app\outputs\flutter-apk\app-release.apk

# Update all packages and run
flutter pub upgrade && flutter run

# Clean, get, and run with verbose
flutter clean; flutter pub get; flutter run -v
```

---

## Environment Variables

### Set Flutter Path (if needed)

```powershell
# Add to PATH (PowerShell)
$env:PATH += ";C:\flutter\bin"

# Verify
flutter --version
```

### Disable Analytics

```powershell
flutter config --no-analytics
```

### Enable Web Support

```powershell
flutter config --enable-web
```

---

## Useful Resources

```
Official Docs:      https://docs.flutter.dev/
DevTools:           https://dart.dev/tools/devtools
Pub.dev:            https://pub.dev/
Flutter GitHub:     https://github.com/flutter/flutter
Dart Cheatsheet:    https://dart.dev/codelabs/dart-cheatsheet
```

---

## Command Quick Reference

| Task | Command |
|------|---------|
| Run app | `flutter run` |
| Test app | `flutter test` |
| Analyze code | `flutter analyze` |
| Clean build | `flutter clean` |
| Get dependencies | `flutter pub get` |
| Build APK | `flutter build apk` |
| View logs | `flutter logs` |
| Doctor (diagnose) | `flutter doctor` |
| Hot reload | Press 'r' in terminal |
| Hot restart | Press 'R' in terminal |
| Stop app | Press 'q' in terminal |

---

## Notes

- 🔄 **Hot Reload** = Reload code (keep app state)
- 🔄 **Hot Restart** = Restart app (lose state)
- 📱 **Debug Mode** = Slow, unoptimized, good for development
- 🚀 **Release Mode** = Fast, optimized, for production
- 💾 **Profile Mode** = Optimized, good for performance testing

---

**Remember**: Most commands start with `flutter` or `dart`

Good luck with your assignment! 🚀
