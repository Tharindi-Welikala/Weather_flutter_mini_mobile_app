import 'package:flutter/material.dart';
import 'package:weather/features/weather/providers/weather_provider.dart';
import 'package:provider/provider.dart';

class AlertsScreen extends StatefulWidget {
  const AlertsScreen({super.key});

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<WeatherProvider>().fetchAlertsForCurrentCity();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<WeatherProvider>();


    return Scaffold(
      appBar: AppBar(
        title: const Text("Alerts"),
        backgroundColor: const Color.fromARGB(255, 110, 146, 210),
        elevation: 4,
        automaticallyImplyLeading: true,
      ),
      body: provider.isLoading
        ? const Center(child: CircularProgressIndicator())
        : provider.alerts.isEmpty
        ? Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.notifications_off,size: 70, color: Colors.green),
                SizedBox(height: 16),
                Text("No active alerts",style: TextStyle(fontSize: 20)),
              ],
            ),
          )
          : ListView.builder(
            itemCount: provider.alerts.length,
            itemBuilder: (context, i) {
              final alert = provider.alerts[i];
          return Card(
            color: Colors.orange.shade50,
            margin:const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            child: ListTile(
              leading: const Icon(Icons.warning,
              color: Colors.orange),
              title: Text(
                alert.event,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                "${alert.description}\n"
                "From: ${alert.start.hour}:00\n"
                "Until: ${alert.end.hour}:00",
              ),

            ),
          );
        },
      ),
    );
  }
}
