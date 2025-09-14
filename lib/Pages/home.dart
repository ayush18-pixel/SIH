import 'package:flutter/material.dart';
import 'Buttons/Crop_Trends.dart';
import 'Buttons/PM_kisan_yojana.dart';
import 'Buttons/farmer_friend.dart';
import 'Buttons/guides.dart';
import 'Buttons/upload_field_info.dart';
import 'Buttons/weather_forecast.dart';
import 'contact_page.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Aura Farmer",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {
              Scaffold.of(context).openDrawer();
            },
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("No new notifications")),
              );
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: const [
            DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.blue,
              ),
              child: Text(
                "Navigation Menu",
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: Icon(Icons.agriculture),
              title: Text("My Crop Info"),
            ),
            ListTile(
              leading: Icon(Icons.person),
              title: Text("Personal Info"),
            ),
            ListTile(
              leading: Icon(Icons.star_rate),
              title: Text("Ratings"),
            ),
            ListTile(
              leading: Icon(Icons.group),
              title: Text("Agri Centre"),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // 🚨 Emergency Contact Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.phone, color: Colors.white),
                label: const Text(
                  "Quick Contact - Crop Experts",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const ContactPage()),
                  );
                },
              ),
            ),
            const SizedBox(height: 20),
            // Grid buttons
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: [
                  _buildSquareButton(
                    context,
                    label: "Crop Trends",
                    icon: Icons.show_chart,
                    color: Colors.redAccent,
                    page: const TrendsPage(),
                  ),
                  _buildSquareButton(
                    context,
                    label: "Upload Field Info",
                    icon: Icons.cloud_upload,
                    color: Colors.green,
                    page: const UploadPage(),
                  ),
                  _buildSquareButton(
                    context,
                    label: "Guides",
                    icon: Icons.grass,
                    color: Colors.orange,
                    page: const GuidesPage(),
                  ),
                  _buildSquareButton(
                    context,
                    label: "Farmer Friend",
                    icon: Icons.handshake,
                    color: Colors.blueAccent,
                    page: const FriendPage(),
                  ),
                  _buildSquareButton(
                    context,
                    label: "PM Kisan Yojana",
                    icon: Icons.account_balance,
                    color: Colors.teal,
                    page: const YojanaPage(),
                  ),
                  _buildSquareButton(
                    context,
                    label: "Weather Forecast",
                    icon: Icons.cloud,
                    color: Colors.indigo,
                    page: const WeatherPage(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSquareButton(BuildContext context,
      {required String label,
        required IconData icon,
        required Color color,
        required Widget page}) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(16),
      ),
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => page),
        );
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 48, color: Colors.white),
          const SizedBox(height: 12),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
                fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
