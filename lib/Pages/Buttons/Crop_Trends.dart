import 'package:flutter/material.dart';

class TrendsPage extends StatelessWidget {
  const TrendsPage({super.key});

  final List<Map<String, String>> dummyPosts = const [
    {
      "title": "Organic Wheat Farming",
      "description": "Farmers in the area are shifting to organic wheat for higher demand.",
      "image": "https://via.placeholder.com/300x200.png?text=Wheat"
    },
    {
      "title": "Smart Irrigation System",
      "description": "IoT based irrigation systems are trending for saving water.",
      "image": "https://via.placeholder.com/300x200.png?text=Irrigation"
    },
    {
      "title": "Paddy Yield Boost",
      "description": "New hybrid seeds are increasing paddy yield by 20%.",
      "image": "https://via.placeholder.com/300x200.png?text=Paddy"
    },
    {
      "title": "Fruit Export Demand",
      "description": "Mango and apple exports are rising in nearby states.",
      "image": "https://via.placeholder.com/300x200.png?text=Fruits"
    },
    {
      "title": "Organic Fertilizers",
      "description": "Natural fertilizers are trending among farmers for soil health.",
      "image": "https://via.placeholder.com/300x200.png?text=Fertilizers"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Trending in Your Area",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: dummyPosts.length,
        padding: const EdgeInsets.all(12),
        itemBuilder: (context, index) {
          final post = dummyPosts[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 5,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                  child: Image.network(
                    post["image"]!,
                    width: double.infinity,
                    height: 180,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        post["title"]!,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        post["description"]!,
                        style: const TextStyle(fontSize: 14, color: Colors.black87),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.favorite_border, color: Colors.red),
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("You liked: ${post["title"]}")),
                              );
                            },
                          ),
                        ],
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
