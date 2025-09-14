import 'package:flutter/material.dart';

class FriendPage extends StatelessWidget {
  const FriendPage({super.key});

  final List<Map<String, String>> farmerPosts = const [
    {
      "name": "Ramesh Kumar",
      "title": "Organic Farming Journey",
      "description":
      "I switched to organic farming last year and have seen a significant improvement in soil health and crop quality.",
      "image": "https://via.placeholder.com/300x150.png?text=Ramesh+Kumar"
    },
    {
      "name": "Sita Devi",
      "title": "Water-Saving Irrigation Tips",
      "description":
      "Sharing my experience with drip irrigation that reduced water usage by 30% while increasing yields.",
      "image": "https://via.placeholder.com/300x150.png?text=Sita+Devi"
    },
    {
      "name": "Vijay Singh",
      "title": "Boosting Wheat Yield",
      "description":
      "Using hybrid seeds and proper crop rotation helped me achieve record wheat production in my farm.",
      "image": "https://via.placeholder.com/300x150.png?text=Vijay+Singh"
    },
    {
      "name": "Anita Sharma",
      "title": "Pest Control Naturally",
      "description":
      "I use natural pesticides and companion planting to protect my crops without harming the environment.",
      "image": "https://via.placeholder.com/300x150.png?text=Anita+Sharma"
    },
    {
      "name": "Raju Patel",
      "title": "Farm Mechanization Experience",
      "description":
      "Invested in small tractors and seeders, and it drastically reduced labor cost and improved efficiency.",
      "image": "https://via.placeholder.com/300x150.png?text=Raju+Patel"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Farmer Friend Blogs")),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: farmerPosts.length,
        itemBuilder: (context, index) {
          final post = farmerPosts[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 4,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (post["image"] != null)
                  ClipRRect(
                    borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(16)),
                    child: Image.network(
                      post["image"]!,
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
                        post["name"]!,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                      const SizedBox(height: 4),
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
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("Read more: ${post["title"]}")),
                            );
                          },
                          child: const Text("Read More"),
                        ),
                      ),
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
