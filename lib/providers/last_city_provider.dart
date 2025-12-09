import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:shared_preferences/shared_preferences.dart';

final lastCityProvider = StateProvider<String?>((ref) => null);

/// ✅ Load saved city when the app starts
final loadLastCityProvider = FutureProvider<void>((ref) async {
  final prefs = await SharedPreferences.getInstance();
  final city = prefs.getString("LAST_CITY");

  if (city != null) {
    ref.read(lastCityProvider.notifier).state = city;
  }
});

/// ✅ Save city locally
Future<void> saveLastCity(String city) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString("LAST_CITY", city);
}
