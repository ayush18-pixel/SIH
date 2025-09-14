import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

// ✅ Gemini API Service
class GeminiService {
  final String apiKey = "AIzaSyBG4C64S01zy8Z3g_1PgyYJIlTnhiPwiPw";

  Future<String> getCropRecommendation(String crops, String ph) async {
    final url = Uri.parse(
        "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent?key=$apiKey");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: json.encode({
        "contents": [
          {
            "parts": [
              {
                "text":
                "I am a farmer. My last 3 crops were: $crops. The pH of my field is $ph. Suggest the best crop I should grow next season in India."
              }
            ]
          }
        ]
      }),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return data["candidates"]?[0]?["content"]?["parts"]?[0]?["text"] ??
          "No suggestion received.";
    } else {
      return "Error: ${response.statusCode} ${response.reasonPhrase}";
    }
  }
}

// ✅ Upload Page (No Image Required)
class UploadPage extends StatefulWidget {
  const UploadPage({super.key});

  @override
  State<UploadPage> createState() => _UploadPageState();
}

class _UploadPageState extends State<UploadPage> {
  final TextEditingController _seasonCropsController = TextEditingController();
  final TextEditingController _phValueController = TextEditingController();
  final GeminiService _geminiService = GeminiService();

  String? _result;
  bool _loading = false;

  void _submitForm() async {
    final crops = _seasonCropsController.text.trim();
    final ph = _phValueController.text.trim();

    if (crops.isEmpty || ph.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("⚠️ Please fill all fields")),
      );
      return;
    }

    setState(() {
      _loading = true;
      _result = null;
    });

    final suggestion = await _geminiService.getCropRecommendation(crops, ph);

    setState(() {
      _loading = false;
      _result = suggestion;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Upload Field Info")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Step 1: Last 3 Season Crops
            const Text(
              "1. Enter Crops for Last 3 Seasons",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _seasonCropsController,
              decoration: InputDecoration(
                hintText: "e.g., Wheat, Rice, Maize",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Step 2: pH Value
            const Text(
              "2. Enter Field pH Value",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _phValueController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "e.g., 6.5",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Submit button
            Center(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding:
                  const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.check, color: Colors.white),
                label: const Text(
                  "Get Crop Suggestion",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
                onPressed: _submitForm,
              ),
            ),
            const SizedBox(height: 20),

            if (_loading)
              const Center(child: CircularProgressIndicator()),

            if (_result != null)
              Card(
                margin: const EdgeInsets.only(top: 20),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    _result!,
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
