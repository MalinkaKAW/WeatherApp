// lib/main.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(const WeatherByIndexApp());
}

class WeatherByIndexApp extends StatelessWidget {
  const WeatherByIndexApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Personalized Weather',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0EA5E9),
          brightness: Brightness.dark,
        ),
        appBarTheme: const AppBarTheme(
          elevation: 0,
          backgroundColor: Color(0xFF0F172A),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        scaffoldBackgroundColor: const Color(0xFF0F172A),
      ),
      home: const WeatherHomePage(),
    );
  }
}

class WeatherHomePage extends StatefulWidget {
  const WeatherHomePage({super.key});

  @override
  State<WeatherHomePage> createState() => _WeatherHomePageState();
}

class _WeatherHomePageState extends State<WeatherHomePage> {
  final TextEditingController _indexController = TextEditingController(text: '224216V');
  bool _loading = false;
  String? _error;
  double? _lat;
  double? _lon;
  String? _requestUrl;
  Map<String, dynamic>? _weatherData;
  DateTime? _lastUpdated;
  bool _cachedTag = false;

  static const String cacheKey = 'cached_weather';

  @override
  void initState() {
    super.initState();
    _loadCache();
    _computeCoordsFromIndex();
  }

  void _computeCoordsFromIndex() {
    final idx = _indexController.text.trim();
    final coords = _deriveLatLonFromIndex(idx);
    setState(() {
      _lat = coords?['lat'];
      _lon = coords?['lon'];
    });
  }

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

  Future<void> _fetchWeather() async {
    setState(() {
      _loading = true;
      _error = null;
      _cachedTag = false;
    });

    final coords = _deriveLatLonFromIndex(_indexController.text.trim());
    final lat = coords?['lat'];
    final lon = coords?['lon'];
    if (lat == null || lon == null) {
      setState(() {
        _error = 'Invalid index — cannot compute coordinates. Enter at least 4 valid digits.';
        _loading = false;
      });
      return;
    }

    final latStr = lat.toStringAsFixed(6);
    final lonStr = lon.toStringAsFixed(6);
    final url = Uri.parse(
        'https://api.open-meteo.com/v1/forecast?latitude=$latStr&longitude=$lonStr&current_weather=true');

    setState(() {
      _requestUrl = url.toString();
      _lat = lat;
      _lon = lon;
    });

    try {
      final response = await http.get(url).timeout(const Duration(seconds: 10));
      if (response.statusCode != 200) {
        throw Exception('HTTP ${response.statusCode}');
      }
      final jsonBody = json.decode(response.body) as Map<String, dynamic>;
      final current = jsonBody['current_weather'];
      if (current == null) {
        throw Exception('No "current_weather" in response');
      }

      final weatherMap = <String, dynamic>{
        'temperature': current['temperature'],
        'windspeed': current['windspeed'],
        'weathercode': current['weathercode'],
        'raw_response': jsonBody,
      };

      final now = DateTime.now();

      setState(() {
        _weatherData = weatherMap;
        _lastUpdated = now;
        _cachedTag = false;
      });

      // cache it
      await _saveCache({
        'index': _indexController.text.trim(),
        'lat': lat,
        'lon': lon,
        'weather': weatherMap,
        'lastUpdated': now.toIso8601String(),
        'requestUrl': url.toString(),
      });
    } catch (e) {
      // On error, try to show cache instead
      setState(() {
        _error = 'Failed to fetch weather: ${e.toString()}';
        _loading = false;
      });
      await _loadCache(showErrorIfNoCache: true);
      return;
    }

    setState(() {
      _loading = false;
    });
  }

  Future<void> _saveCache(Map<String, dynamic> data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(cacheKey, json.encode(data));
  }

  Future<void> _loadCache({bool showErrorIfNoCache = false}) async {
    final prefs = await SharedPreferences.getInstance();
    final cached = prefs.getString(cacheKey);
    if (cached == null) {
      if (showErrorIfNoCache) {
        setState(() {
          _error = _error ?? 'No cached data available.';
        });
      }
      return;
    }
    try {
      final parsed = json.decode(cached) as Map<String, dynamic>;
      final weatherMap = parsed['weather'] as Map<String, dynamic>?;
      final lat = (parsed['lat'] as num?)?.toDouble();
      final lon = (parsed['lon'] as num?)?.toDouble();
      final lastUpdatedStr = parsed['lastUpdated'] as String?;
      final lastUpdated = lastUpdatedStr != null ? DateTime.parse(lastUpdatedStr) : null;
      setState(() {
        _indexController.text = parsed['index'] ?? _indexController.text;
        _lat = lat;
        _lon = lon;
        _weatherData = weatherMap;
        _lastUpdated = lastUpdated;
        _requestUrl = parsed['requestUrl'] ?? _requestUrl;
        _cachedTag = true;
        _error = null;
      });
    } catch (_) {
      if (showErrorIfNoCache) {
        setState(() {
          _error = 'Failed to read cached data.';
        });
      }
    }
  }

  String _formatTime(DateTime? dt) {
    if (dt == null) return '-';
    return DateFormat('yyyy-MM-dd HH:mm:ss').format(dt);
  }

  Widget _buildWeatherDisplay() {
    if (_weatherData == null) {
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 40),
        child: Center(
          child: Column(
            children: [
              Icon(Icons.cloud_queue, size: 64, color: Colors.grey.shade300),
              const SizedBox(height: 16),
              Text(
                'No weather data yet',
                style: TextStyle(color: Colors.grey.shade500, fontSize: 16),
              ),
            ],
          ),
        ),
      );
    }

    final temp = _weatherData?['temperature']?.toString() ?? '-';
    final wind = _weatherData?['windspeed']?.toString() ?? '-';
    final code = _weatherData?['weathercode']?.toString() ?? '-';

    return Column(
      children: [
        // Main weather card with gradient
        Container(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF1E3A5F), Color(0xFF0F2447)],
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF0EA5E9).withOpacity(0.2),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                // Temperature
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Temperature',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '$temp°C',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    Icon(
                      Icons.wb_sunny,
                      color: Colors.white.withOpacity(0.8),
                      size: 56,
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                // Divider
                Container(
                  height: 1,
                  color: Colors.white.withOpacity(0.2),
                ),
                const SizedBox(height: 20),
                // Wind and weather code
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Wind speed
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Wind Speed',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.8),
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '$wind m/s',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    // Divider
                    Container(
                      width: 1,
                      height: 50,
                      color: Colors.white.withOpacity(0.2),
                    ),
                    // Weather code
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'Weather Code',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.8),
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          code,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Info card
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: const Color(0xFF334155)),
          ),
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              Icon(
                Icons.schedule,
                size: 18,
                color: Colors.grey.shade400,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  _formatTime(_lastUpdated),
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade300,
                  ),
                ),
              ),
              if (_cachedTag)
                Container(
                  decoration: BoxDecoration(
                    color: Colors.orange.shade100,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.storage, size: 12, color: Colors.orange.shade700),
                      const SizedBox(width: 4),
                      Text(
                        'Cached',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: Colors.orange.shade700,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final latText = _lat != null ? _lat!.toStringAsFixed(2) : '-';
    final lonText = _lon != null ? _lon!.toStringAsFixed(2) : '-';
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather Dashboard'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header section with gradient
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
                ),
              ),
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Student Index',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _indexController,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    decoration: InputDecoration(
                      hintText: 'e.g., 224216V',
                      hintStyle: TextStyle(color: Colors.white.withOpacity(0.5)),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.white, width: 2),
                      ),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    ),
                    onChanged: (_) => _computeCoordsFromIndex(),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Latitude',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.8),
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              latText,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Longitude',
                              style: TextStyle(
                                color: Colors.white.withOpacity(0.8),
                                fontSize: 12,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              lonText,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Content section
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Fetch button
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0EA5E9),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 2,
                      ),
                      icon: _loading
                          ? SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                                valueColor: AlwaysStoppedAnimation<Color>(Colors.white.withOpacity(0.8)),
                              ),
                            )
                          : const Icon(Icons.cloud_download, size: 22),
                      label: Text(
                        _loading ? 'Fetching Weather...' : 'Fetch Weather',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      onPressed: _loading ? null : () => _fetchWeather(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Error message
                  if (_error != null)
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF7F1D1D),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFDC2626)),
                      ),
                      padding: const EdgeInsets.all(12.0),
                      child: Row(children: [
                        Icon(Icons.error_outline, color: const Color(0xFFFCA5A5), size: 20),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            _error!,
                            style: const TextStyle(
                              color: Color(0xFFFCA5A5),
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ]),
                    ),
                  if (_error != null) const SizedBox(height: 20),
                  // Weather display
                  if (_weatherData != null) _buildWeatherDisplay(),
                  if (_weatherData == null && !_loading && _error == null)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 40),
                      child: Center(
                        child: Column(
                          children: [
                            Icon(Icons.cloud_queue, size: 64, color: Colors.grey.shade700),
                            const SizedBox(height: 16),
                            Text(
                              'No weather data yet',
                              style: TextStyle(color: Colors.grey.shade500, fontSize: 16),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Click "Fetch Weather" to get started',
                              style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                            ),
                          ],
                        ),
                      ),
                    ),
                  const SizedBox(height: 24),
                  // Request URL section
                  Text(
                    'API Request URL',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey.shade300,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E293B),
                      border: Border.all(color: const Color(0xFF334155)),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: SelectableText(
                      _requestUrl ?? 'No request made yet',
                      style: TextStyle(
                        fontSize: 10,
                        fontFamily: 'monospace',
                        color: Colors.grey.shade300,
                        height: 1.5,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
