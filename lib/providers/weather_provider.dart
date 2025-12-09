import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:new_app/models/weather_model.dart';
import 'package:new_app/services/location_service.dart';
import 'package:new_app/services/weather_api.dart';

import 'last_city_provider.dart';

final locationServiceProvider =
    Provider((ref) => LocationService());

/// ☁ MAIN weather provider
final weatherProvider =
    FutureProvider<WeatherModel>((ref) async {

  final city = ref.watch(lastCityProvider);

  /// ✅ City search priority
  if (city != null && city.isNotEmpty) {
    return WeatherAPI.fetchByCity(city);
  }

  /// ✅ GPS fallback
  final position =
      await ref.read(locationServiceProvider).getLocation();

  return WeatherAPI.fetchByLocation(
      position.latitude,
      position.longitude);
});
