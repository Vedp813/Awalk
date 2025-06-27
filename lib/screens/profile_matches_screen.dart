import 'package:flutter/material.dart';

class ProfileDetailScreen extends StatelessWidget {
  final Map<String, String> person;
  final VoidCallback onMatch;
  final VoidCallback onRegret;

  const ProfileDetailScreen({
    super.key,
    required this.person,
    required this.onMatch,
    required this.onRegret,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(person["name"] ?? "Profile"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CircleAvatar(
              backgroundImage: NetworkImage(person["pic"] ?? ""),
              radius: 50,
            ),
            const SizedBox(height: 16),
            Text(
              person["name"] ?? "",
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text("Activity: ${person["activity"] ?? ""}"),
            const SizedBox(height: 4),
            Text("📍 ${person["distance"] ?? ""}"),
            const SizedBox(height: 16),
            Text(
              person["bio"] ?? "",
              style: const TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.close),
                    label: const Text("Regret"),
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent),
                    onPressed: () {
                      onRegret();
                      Navigator.pop(context); // Go back
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.favorite),
                    label: const Text("Match"),
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green),
                    onPressed: () {
                      onMatch();
                      Navigator.pop(context); // Go back
                    },
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
