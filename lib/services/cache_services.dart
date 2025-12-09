import 'dart:convert';
import 'package:new_app/models/weather_model.dart';
import 'package:shared_preferences/shared_preferences.dart';


class CacheService {

  static const String _cacheKey = "CACHED_WEATHER";

  /// ✅ Save weather to local storage
  static Future<void> saveWeather(
      WeatherModel weather) async {

    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
        _cacheKey,
        jsonEncode(weather.toJson()));
  }

  /// ✅ Load weather from local storage
  static Future<WeatherModel?> loadWeather() async {

    final prefs = await SharedPreferences.getInstance();

    final data = prefs.getString(_cacheKey);

    if (data == null) return null;

    return WeatherModel.fromJson(jsonDecode(data));
  }
}
