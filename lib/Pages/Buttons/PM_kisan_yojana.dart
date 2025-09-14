import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class YojanaPage extends StatelessWidget {
  const YojanaPage({super.key});

  final String _url = "https://pmkisan.gov.in/homenew.aspx";

  Future<void> _launchURL() async {
    final Uri uri = Uri.parse(_url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $_url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("PM Kisan Yojana")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.account_balance, size: 100, color: Colors.green),
              const SizedBox(height: 20),
              const Text(
                "Click the button below to visit the official PM Kisan Yojana portal:",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                icon: const Icon(Icons.open_in_browser),
                label: const Text("Open PM Kisan Yojana"),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  textStyle: const TextStyle(fontSize: 16),
                ),
                onPressed: _launchURL,
              )
            ],
          ),
        ),
      ),
    );
  }
}
