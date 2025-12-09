class WeatherModel {
  final String city;
  final double temp;
  final String description;
  final String iconCode; // NEW: OpenWeather icon code

  const WeatherModel({
    required this.city,
    required this.temp,
    required this.description,
    required this.iconCode,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      city: json["name"] ?? "Unknown",
      temp: (json["main"]["temp"] as num).toDouble(),
      description: json["weather"][0]["main"],
      iconCode: json["weather"][0]["icon"], // icon code
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "name": city,
      "main": {"temp": temp},
      "weather": [
        {"main": description, "icon": iconCode}
      ]
    };
  }
}

