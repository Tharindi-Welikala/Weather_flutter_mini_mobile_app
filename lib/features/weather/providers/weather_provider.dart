import 'package:flutter/material.dart';
import 'package:weather/features/weather/data/models/weather_model.dart';
import 'package:weather/features/weather/data/repositories/weather_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'package:weather/features/weather/data/models/alert_model.dart';

class WeatherProvider extends ChangeNotifier {
  final WeatherRepository _repository = WeatherRepository();
  final String defaultCity = "Colombo";

  List<WeatherAlert> alerts = [];


  WeatherModel? currentWeather;
  List<WeatherModel> favorites = [];
  bool isLoading = false;
  String? error;

  WeatherProvider() {
    loadFavorites();
  }

  Future<void> fetchWeather(String city) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      currentWeather = await _repository.fetchCurrentWeather(city);
      await fetchAlertsForCurrentCity();
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addFavorite(WeatherModel weather) async {
    if (!favorites.any((w) => w.cityName == weather.cityName)) {
      favorites.add(weather);
      await _saveFavorites();
      notifyListeners();
    }
  }

  Future<void> removeFavorite(String cityName) async {
    favorites.removeWhere((w) => w.cityName == cityName);
    await _saveFavorites();
    notifyListeners();
  }

  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> saved = prefs.getStringList('favorites') ?? [];

    favorites = saved.map((jsonStr) {
      try {
        return WeatherModel.fromJson(json.decode(jsonStr));
      } catch (e) {
        print('Skipping invalid favorite: $jsonStr');
        return null;
      }
    }).whereType<WeatherModel>().toList();

    notifyListeners();
  }


  Future<void> _saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> jsonList =
        favorites.map((w) => json.encode(w.toJson())).toList();
    prefs.setStringList('favorites', jsonList);
  }

  void clearWeather() {
    currentWeather = null;
    error = null;
    notifyListeners();
  }

  Future<void> fetchDefaultWeather() async {
  await fetchWeather(defaultCity);
  }


  Future<void> fetchAlertsForCurrentCity() async {
    if (currentWeather == null) return;

    isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1));

    alerts = [
      WeatherAlert(
        event: "Heavy Rain Warning",
        description: "Possible flooding in low-lying areas.",
        start: DateTime.now(),
        end: DateTime.now().add(const Duration(hours: 6)),
      ),
    ];

    isLoading = false;
    notifyListeners();
  }


}