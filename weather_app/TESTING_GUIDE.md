# Testing & Screenshots Guide

## 🎬 Running the Modern App

### Step 1: Run the App

```powershell
cd c:\WeatherApp\weather_app
flutter run
```

Choose your platform:
- **Option 1**: Windows (desktop - fastest for testing)
- **Option 2**: Chrome (web)
- **Option 3**: Edge (web)

For **Android** (if you have Android emulator):
```powershell
flutter run -d android
```

### Step 2: Test the App Flow

#### Test 1: Index Entry & Coordinate Calculation
1. Open the app
2. Notice the index field shows `224216V` (pre-filled)
3. Verify coordinates appear below:
   - **Latitude**: 22.42 (5 + 22/10 = 5 + 2.2 = 7.2... wait, let me verify)
   
   Actually for index `224216V`:
   - First two chars: `22` → firstTwo = 22
   - Next two chars: `42` → nextTwo = 42
   - **Latitude** = 5 + (22/10.0) = 5 + 2.2 = **7.20**
   - **Longitude** = 79 + (42/10.0) = 79 + 4.2 = **83.20**

4. Edit the index and watch coordinates update in real-time

#### Test 2: Successful Weather Fetch
1. Ensure you have **internet connection**
2. Tap **"Fetch Weather"** button
3. Observe:
   - ✅ Loading spinner appears in button
   - ✅ Button becomes disabled
   - ✅ Weather data loads (temperature, wind speed, weather code)
   - ✅ Large temperature display with icon
   - ✅ Last updated timestamp appears
   - ✅ Request URL displays below

**Expected Output Example:**
```
Temperature: 15°C
Wind Speed: 8.5 m/s
Weather Code: 2
Last Updated: 2025-11-11 14:32:15
```

#### Test 3: Offline Mode (Error Handling)
1. **Enable Airplane Mode** (toggle in system settings)
2. Tap **"Fetch Weather"** again
3. Observe:
   - ✅ Error message appears: "Failed to fetch weather: ..."
   - ✅ Red error box with icon
   - ✅ App tries to show cached data
   - ✅ If cache exists, "(cached)" badge appears
   - ✅ Previous weather data shows with orange cache indicator

#### Test 4: Invalid Index
1. Clear the index field
2. Type: `ABCD` (non-numeric start)
3. Tap "Fetch Weather"
4. Observe:
   - ✅ Error message: "Invalid index — cannot compute coordinates..."
   - ✅ Friendly error, no crash

#### Test 5: Cold Start (No Cache)
1. Clear app data (Settings → App → Storage → Clear Data)
2. Enter fresh index: `224216V`
3. Tap "Fetch Weather"
4. If internet fails:
   - ✅ Error message
   - ✅ "No cached data available" if this is first fetch

### Step 6: Capture Screenshots

#### Screenshot 1: **Initial State**
- Show: Index input, coordinates (7.20, 83.20), button
- **Purpose**: Demonstrate index entry and coordinate calculation
- **Check URL visible**: Yes (bottom)

**Command for Android:**
```powershell
adb shell screencap -p /sdcard/DCIM/Camera/initial_state.png
```

#### Screenshot 2: **Weather Data Display**
- Show: Full weather card with all details
- **Show**: Temperature, wind speed, weather code, last updated, cached badge (if applicable)
- **Check URL visible**: Yes
- **Purpose**: Demonstrates successful API call and UI

#### Screenshot 3: **Error State (Offline)**
- Show: Red error message box
- Show: Cached data below (if available) with orange "Cached" badge
- **Check URL visible**: Yes
- **Purpose**: Demonstrates error handling and offline fallback

#### Screenshot 4: **Request URL Verification**
- Zoom in on the URL display
- Show the full URL:
```
https://api.open-meteo.com/v1/forecast?latitude=7.20&longitude=83.20&current_weather=true
```
- **Purpose**: Verify API parameters are correct

### Step 7: Recording Video (≤60 seconds)

**Video Script:**
```
[0:00] Show app opening with index 224216V and coordinates (7.20, 83.20)
[0:05] Tap "Fetch Weather" button
[0:10] Wait for data to load, show temperature and weather info
[0:15] Scroll down, point at request URL showing the correct parameters
[0:20] Show last update time and any cached indicator
[0:25] Enable Airplane Mode (show in system settings)
[0:30] Tap "Fetch Weather" again
[0:35] Show error message appearing
[0:40] Show that previous weather data is still visible (from cache)
[0:45] Point out the "(cached)" orange badge
[0:50] Show the URL is the same (helps with verification)
[0:55] Disable Airplane Mode, show app working again
[1:00] END
```

### Step 8: Verify All Requirements

- [ ] Student index displayed: **224216V**
- [ ] Coordinates computed: **7.20, 83.20** (2 decimals)
- [ ] Request URL visible on screen
- [ ] Temperature displayed in °C
- [ ] Wind speed displayed in m/s
- [ ] Weather code displayed (raw number)
- [ ] Last updated time shown (device timestamp)
- [ ] Loading indicator while fetching
- [ ] Error message for failed requests
- [ ] Offline mode shows cached data with badge
- [ ] No crash in any scenario

## 📸 Screenshot Composition Tips

### Good Screenshot Practices
1. **Full screen** - Shows entire UI
2. **Readable text** - All information clear
3. **Include context** - Show how you got there
4. **Multiple angles** - Show success, error, and offline states
5. **URL visible** - Verify API endpoint is correct

### What to Highlight in Report
- Temperature data from successful call
- Request URL with correct latitude/longitude
- Error message when offline
- Cached badge when showing offline data
- Last update timestamp

## 🔍 Debugging Commands

If something goes wrong:

```powershell
# View logs
flutter logs

# Rebuild and run (clean rebuild)
flutter clean
flutter pub get
flutter run

# Verbose output
flutter run -v

# Check device
flutter devices

# Run on specific device
flutter run -d windows  # or android, chrome, etc.
```

## ✅ Submission Checklist

- [ ] App runs without errors
- [ ] All 3 test scenarios work (online, offline, invalid index)
- [ ] Screenshots captured (4+ images)
- [ ] Request URL visible in all screenshots
- [ ] Coordinates showing 2 decimals
- [ ] Video recorded (≤60 seconds)
- [ ] Report written with reflection
- [ ] Project packaged as `project_224216V.zip`

---

**Ready to demo your modern weather dashboard!** 🚀
