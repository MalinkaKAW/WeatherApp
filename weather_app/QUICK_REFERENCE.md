# ⚡ Quick Reference & Commands

## 🚀 Getting Started (30 seconds)

```powershell
cd c:\WeatherApp\weather_app
flutter run
```

Then choose your platform:
- **1** = Windows (fastest, recommended for testing)
- **2** = Chrome
- **3** = Edge

## 📱 Platform-Specific Commands

### Windows Desktop
```powershell
flutter run -d windows
```

### Android Emulator
```powershell
flutter run -d android
# or
flutter run  # and select android from list
```

### Web (Chrome)
```powershell
flutter run -d chrome
```

### Web (Edge)
```powershell
flutter run -d edge
```

## 📊 Development Commands

### Get Dependencies
```powershell
flutter pub get
```

### Clean Build (if issues occur)
```powershell
flutter clean
flutter pub get
flutter run
```

### Code Analysis
```powershell
dart analyze lib/main.dart
# or
flutter analyze
```

### View Logs
```powershell
flutter logs
```

### Hot Reload (in running app)
- Press `r` in terminal to hot reload
- Press `R` for hot restart

### Stop App
- Press `q` in terminal to quit

## 📸 Screenshots & Media

### How to Take Screenshots

**Windows:**
- Press `Print Screen` and paste into Paint
- Or use your built-in screenshot tool (Win+Shift+S)
- Save as PNG

**Android:**
```powershell
adb shell screencap -p /sdcard/DCIM/Camera/screenshot.png
adb pull /sdcard/DCIM/Camera/screenshot.png ./
```

**Chrome/Web:**
- Right-click → Save image as
- Or Press F12, take screenshot via DevTools

### Screenshot Names for Report
```
screenshot_01_initial_state.png
screenshot_02_weather_data.png
screenshot_03_error_offline.png
screenshot_04_url_detail.png
```

## 🎬 Recording Video

### Windows Screen Recording
- Built-in: `Win + G` (Xbox Game Bar)
- OBS Studio (free): https://obsproject.com
- ScreenFlow (Mac): https://www.telestream.net/screenflow

### Basic OBS Setup for Recording
1. Download OBS Studio
2. Add source: Window Capture → Select Flutter window
3. Set resolution: 1280x720 (good for submission)
4. Start recording
5. Run through app flow
6. Stop recording
7. Export as MP4

### Quick Recording Script
- **0:00-0:10**: Show index 224216V, coordinates 7.20, 83.20
- **0:10-0:20**: Tap Fetch Weather, show loading
- **0:20-0:30**: Show temperature, wind, code displayed
- **0:30-0:35**: Scroll, point at request URL
- **0:35-0:40**: Enable Airplane Mode
- **0:40-0:45**: Tap Fetch Weather, show error
- **0:45-0:55**: Show cached data with badge
- **0:55-1:00**: End

## 📝 Project Files Reference

| File | Purpose |
|------|---------|
| `lib/main.dart` | Main app code (modern UI) |
| `pubspec.yaml` | Dependencies configuration |
| `README.md` | Project overview |
| `MODERN_UI_SUMMARY.md` | Design summary |
| `UI_LAYOUT_GUIDE.md` | UI specifications |
| `TESTING_GUIDE.md` | How to test & screenshot |
| `MODERN_UI_COMPLETE.md` | Complete documentation |

## 🎯 Index Information (Your Details)

**Your Index:** `224216V`

**Calculation:**
```
First two digits: 22
Next two digits: 42

Latitude = 5 + (22 / 10.0) = 5 + 2.2 = 7.20
Longitude = 79 + (42 / 10.0) = 79 + 4.2 = 83.20
```

**API Request Format:**
```
https://api.open-meteo.com/v1/forecast
?latitude=7.20
&longitude=83.20
&current_weather=true
```

## ✅ Testing Checklist

- [ ] App runs without errors
- [ ] Index displays: 224216V
- [ ] Coordinates show: 7.20, 83.20 (2 decimals)
- [ ] Button: "Fetch Weather" clickable
- [ ] Loading spinner appears while fetching
- [ ] Temperature, wind, code display correctly
- [ ] Last updated time shows correctly
- [ ] Request URL visible in app
- [ ] Turn on Airplane Mode → shows error/cached
- [ ] Cached badge appears orange
- [ ] No crashes in any scenario

## 🔧 Troubleshooting

### Issue: "Flutter command not found"
**Solution:**
```powershell
# Add Flutter to PATH or use full path
# Usually: C:\path\to\flutter\bin\flutter
flutter doctor  # Check installation
```

### Issue: "No connected devices"
**Solution:**
```powershell
flutter devices  # List available devices
flutter emulators  # Show emulators
flutter emulators --launch <emulator_id>  # Launch emulator
```

### Issue: "Port already in use"
**Solution:**
```powershell
# Kill existing process
Get-Process | Where-Object {$_.Port -eq 8080}
# Or just wait a moment and try again
```

### Issue: "Dependency version conflicts"
**Solution:**
```powershell
flutter clean
flutter pub get
```

### Issue: "Build fails"
**Solution:**
```powershell
flutter clean
flutter pub upgrade
flutter run --verbose  # See detailed error
```

## 📦 Deployment (Packaging for Submission)

### Create Project ZIP

```powershell
# Navigate to parent directory
cd c:\WeatherApp

# Create ZIP (PowerShell)
Compress-Archive -Path weather_app -DestinationPath project_224216V.zip

# OR using command line
# First, install 7-Zip if needed, then:
7z a project_224216V.zip weather_app
```

### Rename Files for Submission
```powershell
# Screenshots
screenshot_224216V_initial.png
screenshot_224216V_weather.png
screenshot_224216V_error.png
screenshot_224216V_url.png

# Video
video_224216V.mp4

# Report
report_224216V.pdf

# Project
project_224216V.zip
```

### Submission Format
```
📦 Your Submission Folder
├── project_224216V.zip (full Flutter project)
├── report_224216V.pdf (≤2 pages with screenshots)
├── video_224216V.mp4 (≤60 seconds demo)
├── screenshot_224216V_01.png
├── screenshot_224216V_02.png
├── screenshot_224216V_03.png
└── screenshot_224216V_04.png
```

## 📚 Documentation Links

- **Flutter Docs**: https://flutter.dev/docs
- **Dart Docs**: https://dart.dev/guides
- **Open-Meteo API**: https://open-meteo.com
- **Material 3 Design**: https://m3.material.io
- **Shared Preferences**: https://pub.dev/packages/shared_preferences

## 💡 Pro Tips

1. **Use Hot Reload** - Press `r` to see changes instantly (usually)
2. **Use Verbose Mode** - `flutter run -v` for debugging
3. **Check `pubspec.yaml`** - All dependencies clearly listed
4. **Monitor Performance** - Use DevTools with `dart devtools`
5. **Test on Multiple Devices** - Emulator + physical device
6. **Keep Screenshots Simple** - One feature per screenshot
7. **Practice Demo** - Run through video script 2-3 times first

## 🎓 Assignment Requirements Reminders

✅ **Must Include in Video:**
- Type/confirm student index (224216V)
- Show computed coordinates (7.20, 83.20)
- Click Fetch Weather → show live result
- Toggle airplane mode and show error/cached state

✅ **Must Include in Report:**
- Student index: 224216V
- Coordinate formula and results
- Screenshots with request URL visible
- 3-5 sentence reflection on learning

✅ **Must Include in App:**
- Text input for index (pre-filled with 224216V)
- Computed lat/lon (2 decimals: 7.20, 83.20)
- Fetch button → API call
- Temperature, wind speed, weather code
- Last updated time
- Request URL displayed
- Loading indicator
- Error handling
- Offline cache with badge

---

**Ready to build and demo!** 🚀

Quick start: `flutter run` → Choose platform → Start testing!
