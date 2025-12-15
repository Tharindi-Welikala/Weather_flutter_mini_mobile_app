import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather/core/utils/region_filter.dart';
import 'package:weather/features/weather/providers/weather_provider.dart';

class RegionFilterScreen extends StatefulWidget {
  const RegionFilterScreen({super.key});

  @override
   createState() => _RegionFilterScreenState();
}

class _RegionFilterScreenState extends State<RegionFilterScreen> {
  String selectedRegion = "All";

  @override
  Widget build(BuildContext context) {
    final regions = getRegions();

    final filteredCities = selectedRegion == "All"
        ? predefinedCities
        : predefinedCities.where((city) => isCityInRegion(city, selectedRegion)).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Regions"),
        backgroundColor: const Color.fromARGB(255, 110, 146, 210),
        elevation: 4,
        automaticallyImplyLeading: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: DropdownButtonFormField<String>(
              initialValue: selectedRegion,
              decoration: InputDecoration(
                labelText: "Select Region",
                border: OutlineInputBorder(),
              ),
              items: regions.map((r) => DropdownMenuItem(value: r, child: Text(r))).toList(),
              onChanged: (value) => setState(() => selectedRegion = value!),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredCities.length,
              itemBuilder: (context, i) {
                final city = filteredCities[i];
                return ListTile(
                  leading: CircleAvatar(child: Text(city[0])),
                  title: Text(city),
                  trailing: Icon(Icons.arrow_forward_ios),
                  onTap: () {
                    final weatherProvider = context.read<WeatherProvider>();
                    weatherProvider.fetchWeather(city);
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Loading weather for $city")),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

final predefinedCities = ["London", "Tokyo", "New York", "Sydney", "Cairo", "Paris", "Dubai", "Singapore"];