class WeatherModel {
  final String city;
  final double temp;
  final String description;

  const WeatherModel({
    required this.city,
    required this.temp,
    required this.description,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      city: json["name"] ?? "Unknown",
      temp: (json["main"]["temp"] as num).toDouble(),
      description: json["weather"][0]["main"],
    );
  }

  /// ✅ Used for offline storage
  Map<String, dynamic> toJson() {
    return {
      "name": city,
      "main": {"temp": temp},
      "weather": [
        {"main": description}
      ]
    };
  }
}
