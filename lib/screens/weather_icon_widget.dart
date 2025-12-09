import 'package:flutter/material.dart';
import 'package:weather_icons/weather_icons.dart';

class WeatherIconWidget extends StatelessWidget {
  final String iconCode;
  final double size;

  const WeatherIconWidget({
    super.key,
    required this.iconCode,
    this.size = 80,
  });

  @override
  Widget build(BuildContext context) {

    IconData icon;

    /// Map OpenWeather codes to WeatherIcons
    switch(iconCode) {
      case "01d":
        icon = WeatherIcons.day_sunny;
        break;
      case "01n":
        icon = WeatherIcons.night_clear;
        break;
      case "02d":
      case "02n":
        icon = WeatherIcons.cloudy;
        break;
      case "03d":
      case "03n":
        icon = WeatherIcons.cloud;
        break;
      case "09d":
      case "09n":
        icon = WeatherIcons.rain;
        break;
      case "10d":
      case "10n":
        icon = WeatherIcons.day_rain_mix;
        break;
      case "11d":
      case "11n":
        icon = WeatherIcons.thunderstorm;
        break;
      case "13d":
      case "13n":
        icon = WeatherIcons.snow;
        break;
      case "50d":
      case "50n":
        icon = WeatherIcons.fog;
        break;
      default:
        icon = WeatherIcons.cloud;
    }

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 800),
      transitionBuilder: (child, animation) {
        return ScaleTransition(scale: animation, child: child);
      },
      child: BoxedIcon(
        icon,
        key: ValueKey(iconCode),
        size: size,
        color: Colors.orangeAccent,
      ),
    );
  }
}
