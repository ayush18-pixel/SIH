import 'package:flutter/material.dart';

class WeatherPage extends StatelessWidget {
  const WeatherPage({super.key});

  // Dummy forecast data
  final List<Map<String, dynamic>> forecast = const [
    {"day": "Monday", "temp": "32°C", "condition": "Sunny", "icon": Icons.wb_sunny},
    {"day": "Tuesday", "temp": "29°C", "condition": "Partly Cloudy", "icon": Icons.cloud_queue},
    {"day": "Wednesday", "temp": "27°C", "condition": "Rainy", "icon": Icons.beach_access},
    {"day": "Thursday", "temp": "30°C", "condition": "Thunderstorm", "icon": Icons.flash_on},
    {"day": "Friday", "temp": "31°C", "condition": "Windy", "icon": Icons.air},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Weather Forecast"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text(
              "Your Region Forecast",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // Current Weather Card
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 4,
              child: Container(
                padding: const EdgeInsets.all(20),
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.blueAccent, Colors.lightBlueAccent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: const [
                    Icon(Icons.wb_sunny, size: 80, color: Colors.yellow),
                    SizedBox(height: 10),
                    Text("32°C", style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.white)),
                    Text("Sunny", style: TextStyle(fontSize: 20, color: Colors.white70)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Forecast List
            Expanded(
              child: ListView.builder(
                itemCount: forecast.length,
                itemBuilder: (context, index) {
                  final dayForecast = forecast[index];
                  return Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    elevation: 2,
                    child: ListTile(
                      leading: Icon(dayForecast["icon"], size: 40, color: Colors.blueAccent),
                      title: Text(
                        dayForecast["day"],
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                      ),
                      subtitle: Text(dayForecast["condition"]),
                      trailing: Text(
                        dayForecast["temp"],
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
