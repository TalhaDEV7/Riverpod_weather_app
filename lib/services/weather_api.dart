import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:new_app/services/cache_services.dart';
import '../models/weather_model.dart';


class WeatherAPI {

  static const String apiKey = "6b3857b4c2967841a1b78df507c7b98b";

  static const String _base =
      "https://api.openweathermap.org/data/2.5/weather";

  /// 🌆 CITY WEATHER (WITH CACHE)
  static Future<WeatherModel> fetchByCity(String city) async {

    try {
      final url =
          "$_base?q=$city&appid=$apiKey&units=metric";

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {

        final weather =
            WeatherModel.fromJson(jsonDecode(response.body));

        /// ✅ Save cache on success
        await CacheService.saveWeather(weather);

        return weather;
      }

      throw Exception("City not found");

    } catch (_) {

      /// 🔁 FALLBACK → OFFLINE CACHE
      final cached = await CacheService.loadWeather();

      if (cached != null) return cached;

      rethrow;
    }
  }

  /// 📍 GPS WEATHER (WITH CACHE)
  static Future<WeatherModel> fetchByLocation(
      double lat, double lon) async {

    try {
      final url =
          "$_base?lat=$lat&lon=$lon&appid=$apiKey&units=metric";

      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {

        final weather =
            WeatherModel.fromJson(jsonDecode(response.body));

        /// ✅ Save cache on success
        await CacheService.saveWeather(weather);

        return weather;
      }

      throw Exception("Location fetch failed");

    } catch (_) {

      /// 🔁 FALLBACK → OFFLINE CACHE
      final cached = await CacheService.loadWeather();

      if (cached != null) return cached;

      rethrow;
    }
  }
}
