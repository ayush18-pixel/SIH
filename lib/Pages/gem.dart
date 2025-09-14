import 'dart:convert';
import 'package:http/http.dart' as http;

class GeminiService {
  static const String apiKey = "AIzaSyBG4C64S01zy8Z3g_1PgyYJIlTnhiPwiPw"; // replace with secure storage later
  static const String apiUrl =
      "https://generativelanguage.googleapis.com/v1beta/models/gemini-2.0-flash:generateContent";

  static Future<String> sendPrompt(String prompt) async {
    final body = {
      "contents": [
        {
          "parts": [
            {"text": prompt}
          ]
        }
      ]
    };

    final response = await http.post(
      Uri.parse("$apiUrl?key=$apiKey"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode(body),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      // navigate to text
      try {
        return data["candidates"][0]["content"]["parts"][0]["text"] ??
            "⚠️ No response text found.";
      } catch (e) {
        return "⚠️ Failed to parse response: $e";
      }
    } else {
      return "❌ Error ${response.statusCode}: ${response.body}";
    }
  }
}
