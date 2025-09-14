import 'package:flutter/material.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    final contacts = [
      {"name": "Fire Department", "phone": "101"},
      {"name": "Ambulance", "phone": "102"},
      {"name": "Disaster Management Helpline", "phone": "108"},
      {"name": "Police", "phone": "100"},
      {"name": "Local Disaster Response Squad", "phone": "+91-9876543210"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Disaster Response Contacts"),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: contacts.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          final contact = contacts[index];
          return ListTile(
            leading: const Icon(Icons.phone, color: Colors.red),
            title: Text(contact["name"]!),
            subtitle: Text(contact["phone"]!),
            trailing: IconButton(
              icon: const Icon(Icons.call, color: Colors.green),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Calling ${contact["phone"]}...")),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
