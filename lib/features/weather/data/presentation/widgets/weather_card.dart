import 'package:flutter/material.dart';
import 'package:weather/core/widgets/weather_icon.dart';
import 'package:weather/features/weather/data/models/weather_model.dart';
import 'package:weather/features/weather/providers/weather_provider.dart';
import 'package:provider/provider.dart';

class WeatherCard extends StatelessWidget {
  final WeatherModel weather;
  final VoidCallback? onTap;
  final bool showFavoriteButton;

  const WeatherCard({
    super.key,
    required this.weather,
    this.onTap,
    this.showFavoriteButton = true,
  });

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();

    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      color: const Color.fromARGB(255, 186, 214, 236),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Text(
                weather.cityName,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 16),
              WeatherIcon(iconCode: weather.iconCode, size: 120),
              const SizedBox(height: 16),
              Text(
                "${weather.temp.round()}°C",
                style: Theme.of(context).textTheme.displayMedium?.copyWith(
                      fontWeight: FontWeight.w300,
                      color: Colors.blueAccent,
                    ),
              ),
              Text(
                weather.mainCondition,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text(
                weather.description.capitalize(),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey[600],
                    ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _InfoChip(icon: Icons.water_drop, label: "${weather.humidity}%"),
                  _InfoChip(icon: Icons.air, label: "${weather.windSpeed} m/s"),
                ],
              ),
              if (showFavoriteButton) ...[
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () {
                    final provider = context.read<WeatherProvider>();
                    if (provider.favorites.any((w) => w.cityName == weather.cityName)) {
                      provider.removeFavorite(weather.cityName);
                    } else {
                      provider.addFavorite(weather);
                    }
                  },
                  icon: Icon(
                    provider.favorites.any((w) => w.cityName == weather.cityName)
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: provider.favorites.any((w) => w.cityName == weather.cityName)
                        ? Colors.red
                        : null,
                  ),
                  label: Text("Favorite"),
                ),
              ]
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(icon, size: 18),
      label: Text(label),
      backgroundColor: Colors.blue.withValues(alpha: 0.1),
    );
  }
}

extension StringExtension on String {
  String capitalize() {
    return isEmpty ? this : this[0].toUpperCase() + substring(1);
  }
}