import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:weather/core/widgets/weather_icon.dart';
import 'package:weather/features/weather/data/models/weather_model.dart';
import 'package:weather/features/weather/providers/weather_provider.dart';
import 'package:weather/features/weather/data/repositories/weather_repository.dart';

class ForecastScreen extends StatefulWidget {
  const ForecastScreen({super.key});

  @override
  State<ForecastScreen> createState() => _ForecastScreenState();
}

class _ForecastScreenState extends State<ForecastScreen> {
  Future<List<WeatherModel>>? _forecastFuture;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final provider = context.read<WeatherProvider>();

    if (_forecastFuture == null && provider.currentWeather != null) {
      _forecastFuture = WeatherRepository().fetchForecast(provider.currentWeather!.cityName);
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Forecast"),
        backgroundColor: const Color.fromARGB(255, 110, 146, 210),
        elevation: 4,
        automaticallyImplyLeading: true,
      ),
      body: Consumer<WeatherProvider>(
        builder: (context, provider, child) {
          if (provider.currentWeather == null) {
            return Center(child: Text("Search a city first on Home"));
          }

          return FutureBuilder<List<WeatherModel>>(
            future: _forecastFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(child: Text("Error: ${snapshot.error}"));
              }
              

              final List<WeatherModel> forecastList = snapshot.data ?? [];

              return ListView.builder(
                padding: EdgeInsets.all(12),
                itemCount: forecastList.length,
                itemBuilder: (context, index) {
                  final day = forecastList[index];
                  return Card(
                    elevation: 3,
                    margin: EdgeInsets.symmetric(vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    color: getTempColor(day.temp),
                    child: ListTile(
                      leading: WeatherIcon(iconCode: day.iconCode, size: 60),
                      title: Text(day.mainCondition),
                      subtitle: Text("${day.temp.round()}°C • ${day.description}"),
                      trailing: Text(
                        DateFormat('EEE, MMM d').format(DateTime.tryParse(day.dtTxt ?? '') ?? DateTime.now()),
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }

  Color getTempColor(double temp) {
    if (temp < 5) return Colors.blue;
    if (temp < 20) return Colors.green;
    return Colors.orange;
  }
}