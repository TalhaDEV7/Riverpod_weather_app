
import 'package:flutter_riverpod/legacy.dart';
import 'package:new_app/services/recent_cities_services.dart';

final recentCitiesProvider =
    StateNotifierProvider<RecentCitiesNotifier, List<String>>(
        (ref) {
  return RecentCitiesNotifier();
});

class RecentCitiesNotifier extends StateNotifier<List<String>> {
  RecentCitiesNotifier() : super([]) {
    loadCities();
  }

  /// Load cities from local storage
  Future<void> loadCities() async {
    state = await RecentCitiesService.fetchCities();
  }

  /// Add new city
  Future<void> addCity(String city) async {
    await RecentCitiesService.addCity(city);
    state = await RecentCitiesService.fetchCities();
  }
}
