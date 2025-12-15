import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:weather/core/widgets/common_app_bar.dart';
import 'package:weather/features/weather/providers/weather_provider.dart';
import 'package:weather/features/weather/data/presentation/widgets/weather_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
   super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<WeatherProvider>();
      final args = ModalRoute.of(context)?.settings.arguments;

      if (args is String) {
        provider.fetchWeather(args);
      } else if (provider.currentWeather == null) {
        provider.fetchDefaultWeather();
      }
    });
  }


  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CommonAppBar(title: "Weather"),
      body: Consumer<WeatherProvider>(
        builder: (context, provider, child) {
          return Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Search Bar
                TextField(
                  controller: _controller,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: const Color.fromARGB(255, 226, 230, 230).withValues(alpha: 0.9),
                    hintText: "Enter city name",
                    hintStyle: TextStyle(color: Colors.grey[600]),
                    prefixIcon: Icon(Icons.search, color: const Color.fromARGB(255, 136, 157, 175)),
                    suffixIcon: IconButton(
                      icon: Icon(Icons.clear, color: const Color.fromARGB(255, 79, 87, 94)),
                      onPressed: () {
                        _controller.clear();
                        provider.fetchDefaultWeather();
                      },
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                  ),
                  onSubmitted: (value) => provider.fetchWeather(value),
                ),
                SizedBox(height: 20),
                // Loading Indicator
                if (provider.isLoading)
                  Center(child: CircularProgressIndicator(valueColor: AlwaysStoppedAnimation(Colors.blue))),
                
                // Weather Display
                if (provider.currentWeather != null) 
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: WeatherCard(weather: provider.currentWeather!),
                  ),

                // Error Message
                if (provider.error != null)
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.red.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.red, width: 1),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.error_outline, color: Colors.red),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              provider.error!,
                              style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          );
        },
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color.fromARGB(255, 110, 146, 210),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        currentIndex: 0,
        onTap: (index) {
          final routes = [
            '/',
            '/forecast',
            '/favorites',
            '/alerts',
            '/regions'
          ];
          if (index != 0) {
            Navigator.pushNamed(context, routes[index]);
          }
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.wb_sunny), label: "Forecast"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favorites"),
          BottomNavigationBarItem(icon: Icon(Icons.warning), label: "Alerts"),
          BottomNavigationBarItem(icon: Icon(Icons.filter_list), label: "Regions"),
        ],
      ),
    );
  }
}
