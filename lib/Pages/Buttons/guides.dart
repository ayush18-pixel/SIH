import 'package:flutter/material.dart';

class GuidesPage extends StatelessWidget {
  const GuidesPage({super.key});

  final List<Map<String, String>> articles = const [
    {
      "title": "Maximizing Wheat Yield",
      "description":
      "Learn the best practices for soil preparation, irrigation, and fertilizer application to maximize wheat yield.",
      "image": "https://via.placeholder.com/300x150.png?text=Wheat+Guide"
    },
    {
      "title": "Paddy Cultivation Techniques",
      "description":
      "Discover modern paddy cultivation techniques that improve productivity and reduce water usage.",
      "image": "https://via.placeholder.com/300x150.png?text=Paddy+Guide"
    },
    {
      "title": "Organic Fertilizers Benefits",
      "description":
      "Understand the advantages of using organic fertilizers to improve soil health and crop quality.",
      "image": "https://via.placeholder.com/300x150.png?text=Fertilizers"
    },
    {
      "title": "Crop Rotation Methods",
      "description":
      "Implement effective crop rotation strategies to maintain soil fertility and reduce pests.",
      "image": "https://via.placeholder.com/300x150.png?text=Crop+Rotation"
    },
    {
      "title": "Irrigation Management Tips",
      "description":
      "Optimize your irrigation system to save water while ensuring optimal crop growth.",
      "image": "https://via.placeholder.com/300x150.png?text=Irrigation"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Guides & Articles")),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: articles.length,
        itemBuilder: (context, index) {
          final article = articles[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (article["image"] != null)
                  ClipRRect(
                    borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(16)),
                    child: Image.network(
                      article["image"]!,
                      width: double.infinity,
                      height: 150,
                      fit: BoxFit.cover,
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        article["title"]!,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        article["description"]!,
                        style: const TextStyle(fontSize: 14, color: Colors.black87),
                      ),
                      const SizedBox(height: 8),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Read more: ${article["title"]}")),
                            );
                          },
                          child: const Text("Read More"),
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
