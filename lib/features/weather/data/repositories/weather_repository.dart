import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:weather/features/weather/data/models/weather_model.dart';
import 'package:weather/core/constants/api_keys.dart';

class WeatherRepository {
  static const String _baseUrl = "https://api.openweathermap.org/data/2.5";

  Future<WeatherModel> fetchCurrentWeather(String city) async {
    final response = await http.get(Uri.parse(
        "$_baseUrl/weather?q=$city&appid=${ApiKeys.openWeatherMap}&units=metric"));

    if (response.statusCode == 200) {
      return WeatherModel.fromJson(json.decode(response.body));
    } else {
      throw Exception("Failed to load weather");
    }
  }

  Future<List<WeatherModel>> fetchForecast(String city) async {
    final response = await http.get(Uri.parse(
      "$_baseUrl/forecast?q=$city&appid=${ApiKeys.openWeatherMap}&units=metric",
    ));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      List<WeatherModel> forecast = [];
      for (var item in data['list']) {
        final dtTxt = item['dt_txt'];
        // Take only one per day (12:00)
        if (dtTxt.endsWith("12:00:00")) {
          forecast.add(WeatherModel(
            cityName: city,
            temp: item['main']['temp'].toDouble(),
            mainCondition: item['weather'][0]['main'],
            description: item['weather'][0]['description'],
            iconCode: item['weather'][0]['icon'],
            humidity: item['main']['humidity'],
            windSpeed: item['wind']['speed'].toDouble(),
            dtTxt: item['dt_txt'],
            lat: data['city']['coord']['lat'].toDouble(),
            lon: data['city']['coord']['lon'].toDouble(),
          ));
        }
      }
      return forecast;
    }
    throw Exception("Forecast failed");
  }


  Future<WeatherModel> fetchWeatherByLocation(
    double latitude,
    double longitude,
    ) async {
    final response = await http.get(
      Uri.parse(
        'https://api.openweathermap.org/data/2.5/weather'
        '?lat=$latitude&lon=$longitude'
        '&units=metric'
        '&appid=${ApiKeys.openWeatherMap}',
      ),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load weather by location');
    }

    final data = json.decode(response.body);
    return WeatherModel.fromJson(data);
  }


}