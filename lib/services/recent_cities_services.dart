import 'package:shared_preferences/shared_preferences.dart';

class RecentCitiesService {

  static const String _key = "RECENT_CITIES";

  /// ✅ Save searched city (max 5)
  static Future<void> addCity(String city) async {

    final prefs = await SharedPreferences.getInstance();

    List<String> cities =
        prefs.getStringList(_key) ?? [];

    /// Remove duplicates
    cities.remove(city);

    /// Insert newest at top
    cities.insert(0, city);

    /// Keep max 5 items
    if (cities.length > 5) {
      cities = cities.sublist(0, 5);
    }

    await prefs.setStringList(_key, cities);
  }

  /// ✅ Read cached list
  static Future<List<String>> fetchCities() async {

    final prefs = await SharedPreferences.getInstance();

    return prefs.getStringList(_key) ?? [];
  }
}
