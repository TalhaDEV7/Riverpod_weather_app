import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/weather_provider.dart';
import '../providers/recent_cities_provider.dart';
import '../providers/last_city_provider.dart';
import 'weather_icon_widget.dart';

class HomePage extends ConsumerWidget {
  HomePage({super.key});

  final TextEditingController controller = TextEditingController();

  LinearGradient _getCardGradient(String iconCode) {
    if (iconCode.contains('n')) {
      return const LinearGradient(
        colors: [Colors.indigo, Colors.black87],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    } else {
      return const LinearGradient(
        colors: [Colors.lightBlue, Colors.blueAccent],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      );
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weatherAsync = ref.watch(weatherProvider);
    final recentCities = ref.watch(recentCitiesProvider);

    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      appBar: AppBar(
        title: const Text("Weather App"),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            tooltip: 'Use current location',
            onPressed: () {
              ref.read(lastCityProvider.notifier).state = null;
              ref.refresh(weatherProvider);
            },
            icon: const Icon(Icons.my_location),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// SEARCH BAR + SEARCH BUTTON
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: InputDecoration(
                      hintText: "Search city...",
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 16),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                  ),
                  onPressed: () {
                    final city = controller.text.trim();
                    if (city.isNotEmpty) {
                      ref.read(lastCityProvider.notifier).state = city;
                      ref.read(recentCitiesProvider.notifier).addCity(city);
                      ref.refresh(weatherProvider);
                    }
                  },
                  child: const Text("Search", style: TextStyle(fontSize: 16)),
                ),
              ],
            ),

            const SizedBox(height: 12),

            /// RECENT CITIES (NOW UNDER SEARCH BAR)
            if (recentCities.isNotEmpty) ...[
              const Text(
                "Recent Searches",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: recentCities.map((city) {
                  return ActionChip(
                    backgroundColor: Colors.blue.shade50,
                    avatar: const Icon(Icons.history, size: 18),
                    label: Text(city),
                    onPressed: () {
                      ref.read(lastCityProvider.notifier).state = city;
                      ref.refresh(weatherProvider);
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
            ],

            /// WEATHER PANEL
            Expanded(
              child: weatherAsync.when(
                data: (weather) {
                  return SingleChildScrollView(
                    child: Column(
                      children: [

                        /// MAIN WEATHER CARD
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            gradient: _getCardGradient(weather.iconCode),
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black26,
                                blurRadius: 12,
                                offset: Offset(0, 6),
                              )
                            ],
                          ),
                          child: Column(
                            children: [
                              Text(
                                weather.city,
                                style: const TextStyle(
                                    fontSize: 32,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                "${weather.temp.toStringAsFixed(1)}°C",
                                style: const TextStyle(
                                    fontSize: 60,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                weather.description,
                                style: const TextStyle(
                                    fontSize: 20, color: Colors.white70),
                              ),
                              const SizedBox(height: 20),

                              /// Animated Weather Icon
                              WeatherIconWidget(
                                iconCode: weather.iconCode,
                                size: 100,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),

                        /// ADDITIONAL WEATHER INFO CARD
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [
                              BoxShadow(
                                  color: Colors.black12,
                                  blurRadius: 12,
                                  offset: const Offset(0, 6)),
                            ],
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Column(
                                children: [
                                  const Icon(Icons.thermostat_outlined,
                                      size: 28, color: Colors.orangeAccent),
                                  const SizedBox(height: 8),
                                  Text("${weather.temp.toStringAsFixed(1)}°C"),
                                  const Text("Feels like"),
                                ],
                              ),
                              Column(
                                children: const [
                                  Icon(Icons.water_drop, size: 28, color: Colors.blue),
                                  SizedBox(height: 8),
                                  Text("60%"),
                                  Text("Humidity"),
                                ],
                              ),
                              Column(
                                children: const [
                                  Icon(Icons.air, size: 28, color: Colors.green),
                                  SizedBox(height: 8),
                                  Text("12 km/h"),
                                  Text("Wind"),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
                error: (err, _) => Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Icon(Icons.error_outline, size: 56, color: Colors.red),
                      SizedBox(height: 10),
                      Text("Failed to load weather", style: TextStyle(fontSize: 16)),
                    ],
                  ),
                ),
                loading: () => const Center(child: CircularProgressIndicator()),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
