import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather/features/weather/providers/weather_provider.dart';
import 'package:weather/features/weather/data/presentation/widgets/weather_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Favorite Cities"),
        backgroundColor: const Color.fromARGB(255, 110, 146, 210),
        elevation: 4,
        automaticallyImplyLeading: true,
      ),
      body: Consumer<WeatherProvider>(
        builder: (context, provider, child) {
          if (provider.favorites.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border, size: 80, color: Colors.grey),
                  SizedBox(height: 16),
                  Text("No favorites yet", style: TextStyle(fontSize: 18)),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: EdgeInsets.all(12),
            itemCount: provider.favorites.length,
            itemBuilder: (context, index) {
              final city = provider.favorites[index];
              return Dismissible(
                key: ValueKey(city.cityName),
                direction: DismissDirection.endToStart,
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: EdgeInsets.only(right: 20),
                  child: Icon(Icons.delete, color: Colors.white),
                ),
                onDismissed: (_) {
                  provider.removeFavorite(city.cityName);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("${city.cityName} removed")),
                  );
                },
                child: WeatherCard(
                  weather: city,
                  showFavoriteButton: false,
                  onTap: () {
                    provider.fetchWeather(city.cityName);
                    Navigator.popUntil(context, (route) => route.isFirst);
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}