import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather/features/weather/providers/weather_provider.dart';
import 'package:weather/features/weather/data/presentation/screens/home_screen.dart';
import 'package:weather/features/weather/data/presentation/screens/forecast_screen.dart';
import 'package:weather/features/weather/data/presentation/screens/favorites_screen.dart';
import 'package:weather/features/weather/data/presentation/screens/alerts_screen.dart';
import 'package:weather/features/weather/data/presentation/screens/region_filter_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => WeatherProvider()..fetchDefaultWeather(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather App',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      initialRoute: '/',
      routes: {
        '/': (_) => HomeScreen(),
        '/forecast': (_) => ForecastScreen(),
        '/favorites': (_) => FavoritesScreen(),
        '/alerts': (_) => AlertsScreen(),
        '/regions': (_) => RegionFilterScreen(),
      },
    );
  }
}