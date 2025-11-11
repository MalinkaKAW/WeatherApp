# Personalized Weather Dashboard - Assignment Implementation

## Student Information
- **Student Index**: 224216V
- **Platform**: Android (Flutter)
- **API**: Open-Meteo (no key required)

## Coordinate Derivation

### Formula:
```
firstTwo = int(index[0..1])
nextTwo = int(index[2..3])
lat = 5 + (firstTwo / 10.0)
lon = 79 + (nextTwo / 10.0)
```

### Your Index Calculation (224216V):
```
Index: 224216V
First two digits: 22
Next two digits: 42
Latitude: 5 + (22 / 10.0) = 5 + 2.2 = 7.2
Longitude: 79 + (42 / 10.0) = 79 + 4.2 = 83.2
```

## Features Implemented

### 1. ✅ Index Input & Display
- Pre-filled with your student index (224216V)
- Real-time coordinate computation as you edit
- Shows index in the UI

### 2. ✅ Coordinate Display
- Latitude: 7.20 (2 decimals)
- Longitude: 83.20 (2 decimals)
- Updates dynamically as index changes

### 3. ✅ Weather API Integration
- **API URL**: `https://api.open-meteo.com/v1/forecast?latitude=LAT&longitude=LON&current_weather=true`
- **Request URL displayed**: Shows exact URL used for verification
- **Data fetched**:
  - Temperature (°C)
  - Wind Speed (m/s)
  - Weather Code (raw number)

### 4. ✅ Loading & Error Handling
- Loading spinner displays while fetching
- Friendly error messages on failure
- HTTP timeout (10 seconds)
- Network error handling

### 5. ✅ Offline Caching with shared_preferences
- Last successful result cached locally
- Shows "(cached)" tag when offline data is displayed
- Automatically uses cache if network fails
- Persists across app restarts

### 6. ✅ Last Updated Timestamp
- Records device clock time on successful fetch
- Displays in format: `yyyy-MM-dd HH:mm:ss`
- Updates with each fetch

### 7. ✅ Clean UI
- Material Design 3 with Teal theme
- Organized card-based layout
- Responsive text fields and buttons
- Clear labels and visual hierarchy

## Project Structure

```
weather_app/
├── lib/
│   └── main.dart          # Main app (all logic in one file for simplicity)
├── pubspec.yaml           # Dependencies
├── android/               # Android platform code
├── ios/                   # iOS platform code
└── test/                  # Tests
```

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  http: ^1.1.0              # For API calls
  shared_preferences: ^2.2.0 # For caching
  intl: ^0.19.0             # For date formatting
```

## How to Run

```bash
cd c:\WeatherApp\weather_app
flutter pub get
flutter run
```

For Android emulator:
```bash
flutter run -d emulator-5554
```

## Testing the Features

### Online Mode (Network Available)
1. Launch the app
2. Index should show: **224216V**
3. Coordinates should show: **Lat 7.20, Lon 83.20**
4. Tap "Fetch Weather" button
5. Should display:
   - Temperature (°C)
   - Wind Speed (m/s)
   - Weather Code
   - Last Updated time
   - Request URL visible at bottom
   - No "(cached)" tag

### Offline Mode (No Network)
1. Enable Airplane Mode on device
2. Tap "Fetch Weather" button
3. Should show error message: "Failed to fetch weather..."
4. Previous data should load from cache with "(cached)" tag
5. Disable Airplane Mode and tap again to go online

## Code Highlights

### Coordinate Derivation Function
```dart
Map<String, double?>? _deriveLatLonFromIndex(String index) {
  if (index.length < 4) return {'lat': null, 'lon': null};
  final firstTwoStr = index.substring(0, 2);
  final nextTwoStr = index.substring(2, 4);
  final firstTwo = int.tryParse(firstTwoStr);
  final nextTwo = int.tryParse(nextTwoStr);
  if (firstTwo == null || nextTwo == null) return {'lat': null, 'lon': null};
  final lat = 5 + (firstTwo / 10.0);
  final lon = 79 + (nextTwo / 10.0);
  return {'lat': lat, 'lon': lon};
}
```

### Weather Fetching with Caching
```dart
Future<void> _fetchWeather({bool forceNetwork = true}) async {
  // ... coordinate validation ...
  
  try {
    final response = await http.get(url).timeout(const Duration(seconds: 10));
    // Parse JSON and cache result
    await _saveCache({...});
  } catch (e) {
    // On error, fallback to cache
    await _loadCache(showErrorIfNoCache: true);
  }
}
```

## Deliverables Checklist

- [ ] 1. **project_224216V.zip** - Full Flutter project (ready to zip)
- [ ] 2. **report_224216V.pdf** - Assignment report (≤2 pages)
  - [ ] Student index: 224216V
  - [ ] Formula shown with calculation
  - [ ] Coordinates: Lat 7.20, Lon 83.20
  - [ ] Screenshots with request URL visible
  - [ ] 3-5 sentence reflection (concepts learned, challenges faced)
- [ ] 3. **video_224216V.mp4** - Demo video (≤60s)
  - [ ] Show index in UI
  - [ ] Tap Fetch → show weather data with URL
  - [ ] Enable Airplane Mode → show error + cached data
  - [ ] Disable Airplane Mode → show fresh data

## What You Learned (Sample Reflection)

*Include 3-5 sentences in your report:*

"This assignment taught me how to derive algorithmic locations from student indices and integrate with RESTful APIs. The Open-Meteo API was straightforward to use without authentication. The main challenge was implementing proper error handling and offline caching using shared_preferences, which required careful state management. I learned that displaying the request URL helps with debugging API issues. Handling both online and offline scenarios in Flutter made me appreciate the importance of user feedback (loading indicators and error messages)."

## API Response Example

```json
{
  "latitude": 7.2,
  "longitude": 83.2,
  "generationtime_ms": 0.123,
  "utc_offset_seconds": 0,
  "timezone": "GMT",
  "timezone_abbreviation": "GMT",
  "elevation": 0.0,
  "current_weather": {
    "temperature": 28.5,
    "windspeed": 12.3,
    "winddirection": 240,
    "weathercode": 2,
    "is_day": true,
    "time": "2025-11-11T10:30"
  }
}
```

## Troubleshooting

| Issue | Solution |
|-------|----------|
| "Failed to fetch weather" | Check internet connection, API may be blocked by network |
| "Invalid index" | Ensure index starts with 4+ digits (224216V is valid) |
| No cached data | Make sure at least one successful fetch was done before going offline |
| App crashes on startup | Run `flutter clean && flutter pub get` |
| Emulator has no internet | Ensure emulator has -netfast flag or network configured |

## Important Notes for Video & Report

✅ **Show in Video:**
- Start with index 224216V visible
- Click "Fetch Weather"
- Display request URL at bottom
- Show weather data with timestamp
- Toggle airplane mode
- Click fetch again (should show cached + error)

✅ **Show in Report:**
- Screenshot of main screen with URL visible
- Mention the coordinate derivation math
- Include brief reflection on challenges
- Optional: Screenshot of offline/cached state

## References

- **Flutter Docs**: https://docs.flutter.dev/
- **Open-Meteo API**: https://open-meteo.com/en/docs
- **shared_preferences**: https://pub.dev/packages/shared_preferences
- **http package**: https://pub.dev/packages/http

---

**Status**: ✅ Ready for testing and demo
**Last Updated**: November 11, 2025
