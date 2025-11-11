# Visual Guide & UI Reference

## App Layout

```
┌─────────────────────────────────────┐
│    Personalized Weather (Open-Meteo)│  ← AppBar
├─────────────────────────────────────┤
│                                     │
│  Student Index                      │  ← Label
│  ┌──────────────────────────────┐   │
│  │   [  224216V        ]        │   │  ← TextInput
│  └──────────────────────────────┘   │
│                                     │
│  Latitude: 7.20   │  Longitude: 83.20  ← Coordinates
│                                     │
│  ┌──────────────────────────────┐   │
│  │ ☁️  Fetch Weather            │   │  ← Button
│  └──────────────────────────────┘   │
│                                     │
│                                     │
│  ┌──────────────────────────────┐   │
│  │ Temperature:  28.5 °C        │   │  ← Data Card
│  │ Wind speed:   12.3 m/s       │   │  (only if data)
│  │ Weather code: 2              │   │
│  │                              │   │
│  │ Last updated: 2025-11-11...  │   │
│  │              [cached]        │   │
│  └──────────────────────────────┘   │
│                                     │
│  Request URL (for verification):    │  ← URL Label
│  ┌──────────────────────────────┐   │
│  │ https://api.open-meteo...    │   │  ← Selectable URL
│  │ latitude=7.2&longitude=83... │   │
│  └──────────────────────────────┘   │
│                                     │
│  Index shown: 224216V               │
│  Coordinates shown: Lat 7.20, Lon   │
│                    83.20            │
│                                     │
│  Notes:                             │
│  - App caches last successful...    │
│                                     │
│              Built for assignment   │
│              - shows online &       │
│              offline behaviors.     │
│                                     │
└─────────────────────────────────────┘
```

## States & Transitions

### 1. Initial State (Empty/Cached)
```
┌──────────────────────┐
│  Index: 224216V      │
│  Lat: 7.20           │
│  Lon: 83.20          │
│  [Fetch Weather]     │
│                      │
│  (No data yet)       │
│                      │
│  URL: -              │
└──────────────────────┘
```

### 2. Loading State
```
┌──────────────────────┐
│  Index: 224216V      │
│  Lat: 7.20           │
│  Lon: 83.20          │
│  [⏳ Fetching...]    │ ← Spinner, button disabled
│                      │
│  (Fetching...)       │
│                      │
│  URL: https://...    │
└──────────────────────┘
```

### 3. Success State (Fresh Data)
```
┌──────────────────────┐
│  Index: 224216V      │
│  Lat: 7.20           │
│  Lon: 83.20          │
│  [☁️ Fetch Weather]  │ ← Enabled
│                      │
│  ┌────────────────┐  │
│  │ Temp: 28.5°C   │  │
│  │ Wind: 12.3m/s  │  │
│  │ Code: 2        │  │
│  │ Time: 10:30:45 │  │ ← No cached tag
│  └────────────────┘  │
│  URL: https://...    │
└──────────────────────┘
```

### 4. Error State (Offline, then Cached)
```
┌──────────────────────┐
│  Index: 224216V      │
│  Lat: 7.20           │
│  Lon: 83.20          │
│  [☁️ Fetch Weather]  │
│                      │
│  ⚠️ Failed to fetch   │ ← Error message
│     weather:         │
│     Connection...    │
│                      │
│  ┌────────────────┐  │
│  │ Temp: 25.0°C   │  │
│  │ Wind: 10.2m/s  │  │
│  │ Code: 1        │  │
│  │ Time: 09:15:20 │  │
│  │ [cached]       │  │ ← Cached tag
│  └────────────────┘  │
│  URL: https://...    │
└──────────────────────┘
```

## Color Scheme

```
┌─────────────────────────────────┐
│ Primary Color: Teal             │
│ ■■■■■■■■■■ #008080             │
├─────────────────────────────────┤
│ Secondary/Accent Color: Cyan    │
│ ■■■■■■■■■■ #00BCD4             │
├─────────────────────────────────┤
│ Success Color: Green            │
│ ■■■■■■■■■■ #4CAF50             │
├─────────────────────────────────┤
│ Error/Warning Color: Red        │
│ ■■■■■■■■■■ #F44336             │
├─────────────────────────────────┤
│ Card Background: White          │
│ ■■■■■■■■■■ #FFFFFF             │
├─────────────────────────────────┤
│ Text Primary: Dark Gray         │
│ ■■■■■■■■■■ #212121             │
├─────────────────────────────────┤
│ Text Secondary: Medium Gray     │
│ ■■■■■■■■■■ #757575             │
└─────────────────────────────────┘
```

## Input Validation

```
Input: [Empty]
Result: "Invalid index — cannot compute coordinates"
┌────────────────────────────────────┐
│ ⚠️ Invalid index — cannot compute  │
│    coordinates. Enter at least 4   │
│    valid digits.                   │
└────────────────────────────────────┘

Input: "AB" (2 digits, non-numeric)
Result: Same error message

Input: "1234" (4 digits, valid)
Result: Computes lat/lon
Latitude: 5.10, Longitude: 79.30

Input: "224216V" (alphanumeric, 4+ digits valid)
Result: ✓ Valid, computes normally
Latitude: 7.20, Longitude: 83.20
```

## Data Flow Diagram

```
┌─────────────────────┐
│   App Starts        │
│   - Load Cache      │
└──────────┬──────────┘
           │
           ▼
┌─────────────────────┐
│  Show UI with:      │
│  - Index: 224216V   │
│  - Lat: 7.20        │
│  - Lon: 83.20       │
│  - [Fetch] Button   │
└──────────┬──────────┘
           │
    User taps Fetch
           │
           ▼
┌─────────────────────┐
│  Validate Index     │
│  Compute Coords     │
│  Build URL          │
└────────┬────────────┘
         │
         ▼
┌─────────────────────┐
│ Show Loading        │
│ Make HTTP GET       │
│ (Timeout: 10s)      │
└────────┬────────────┘
         │
    ┌────┴────┐
    │          │
    ▼          ▼
┌────────┐ ┌──────────┐
│Success │ │  Error   │
└───┬────┘ └────┬─────┘
    │           │
    ▼           ▼
┌─────────┐ ┌────────────┐
│Parse    │ │Load Cache  │
│JSON     │ │Show Error  │
└───┬─────┘ └───┬────────┘
    │           │
    ▼           ▼
┌─────────┐ ┌──────────────┐
│Cache to │ │Display Cache │
│Prefs    │ │with [cached] │
└───┬─────┘ │tag           │
    │       └──────┬───────┘
    │              │
    └──────┬───────┘
           │
           ▼
    ┌─────────────────┐
    │Display Result   │
    │Hide Loading     │
    │Re-enable Button │
    └─────────────────┘
```

## API Call Example

### Request
```
GET /v1/forecast?latitude=7.2&longitude=83.2&current_weather=true
Host: api.open-meteo.com
Connection: keep-alive
Timeout: 10 seconds
```

### Response (200 OK)
```json
{
  "latitude": 7.2,
  "longitude": 83.2,
  "generationtime_ms": 0.102,
  "utc_offset_seconds": 0,
  "timezone": "GMT",
  "timezone_abbreviation": "GMT",
  "elevation": 0.0,
  "current_weather": {
    "temperature": 28.5,        ◄─── Displayed
    "windspeed": 12.3,          ◄─── Displayed
    "winddirection": 240,
    "weathercode": 2,           ◄─── Displayed
    "is_day": true,
    "time": "2025-11-11T10:30"
  }
}
```

## Caching Mechanism

```
┌──────────────────────────────────────┐
│  shared_preferences Storage          │
│                                      │
│  Key: "cached_weather"               │
│  ┌──────────────────────────────┐    │
│  │ {                            │    │
│  │   "index": "224216V",        │    │
│  │   "lat": 7.2,               │    │
│  │   "lon": 83.2,              │    │
│  │   "weather": {              │    │
│  │     "temperature": 28.5,    │    │
│  │     "windspeed": 12.3,      │    │
│  │     "weathercode": 2        │    │
│  │   },                        │    │
│  │   "lastUpdated":            │    │
│  │     "2025-11-11T10:30:00",  │    │
│  │   "requestUrl": "https://..." │   │
│  │ }                            │    │
│  └──────────────────────────────┘    │
│                                      │
│  ✓ Persists across app sessions      │
│  ✓ JSON serialized for storage       │
│  ✓ Auto-loaded on startup            │
│  ✓ Updated on each successful fetch  │
└──────────────────────────────────────┘
```

## Offline Behavior

```
Online Mode:
┌────────────────────────┐
│ [Fetch Weather]        │  ← Button enabled
│ (Network available)    │
├────────────────────────┤
│ ✓ Calls API            │
│ ✓ Updates cache        │
│ ✓ Shows new data       │
│ ✗ No [cached] tag      │
└────────────────────────┘

Offline Mode (Airplane Mode On):
┌────────────────────────┐
│ [Fetch Weather]        │  ← Button enabled
│ (No network)           │
├────────────────────────┤
│ ✗ API call fails       │
│ ✓ Shows error message  │
│ ✓ Loads from cache     │
│ ✓ Shows [cached] tag   │
│ (previous data shown)  │
└────────────────────────┘

Back Online:
┌────────────────────────┐
│ [Fetch Weather]        │  ← Button enabled
│ (Network available)    │
├────────────────────────┤
│ ✓ Calls API            │
│ ✓ New data replaces    │
│   cached data          │
│ ✗ [cached] tag removed │
│ (fresh data shown)     │
└────────────────────────┘
```

## UI Components Reference

### TextField (Index Input)
```dart
TextField(
  controller: _indexController,
  decoration: InputDecoration(
    border: OutlineInputBorder(),
    hintText: 'e.g., 194174B'
  ),
  onChanged: (_) => _computeCoordsFromIndex(),
)
```
- Outlined border style
- Hint text shows example
- Real-time validation

### ElevatedButton (Fetch Weather)
```dart
ElevatedButton.icon(
  icon: _loading ? CircularProgressIndicator(...) 
                 : Icon(Icons.cloud),
  label: _loading ? 'Fetching...' : 'Fetch Weather',
  onPressed: _loading ? null : () => _fetchWeather(),
)
```
- Shows spinner when loading
- Text changes state
- Disabled during fetch

### Card (Weather Data)
```dart
Card(
  elevation: 4,
  child: Padding(
    padding: EdgeInsets.all(12),
    child: Column(...)
  )
)
```
- Elevated shadow
- Consistent padding
- Column layout for data

### Chip (Cached Tag)
```dart
if (_cachedTag)
  Chip(label: Text('cached'))
```
- Appears only when using cached data
- Visual indicator of data source

### Error Container
```dart
Card(
  color: Colors.red.shade50,
  child: Padding(
    padding: EdgeInsets.all(10),
    child: Row(
      children: [
        Icon(Icons.error_outline, color: Colors.redAccent),
        Expanded(child: Text(_error!))
      ]
    )
  )
)
```
- Light red background
- Error icon
- Full width with padding
