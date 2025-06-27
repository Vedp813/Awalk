import 'package:flutter/material.dart';
import 'profile_matches_screen.dart';

class MatchesScreen extends StatefulWidget {
  const MatchesScreen({super.key});

  @override
  State<MatchesScreen> createState() => _MatchesScreenState();
}

class _MatchesScreenState extends State<MatchesScreen> {
  List<Map<String, String>> matchRequests = [
    {
      "name": "Emily",
      "bio": "Let’s go for a jog! 🏃‍♀️",
      "distance": "2 km",
      "activity": "Walking",
      "pic": "https://randomuser.me/api/portraits/women/65.jpg"
    },
    {
      "name": "David",
      "bio": "Ready to smash! 🏸",
      "distance": "1.2 km",
      "activity": "Badminton",
      "pic": "https://randomuser.me/api/portraits/men/22.jpg"
    },
    {
      "name": "Asha",
      "bio": "Cricket fan and weekend warrior",
      "distance": "3.5 km",
      "activity": "Cricket",
      "pic": "https://randomuser.me/api/portraits/women/32.jpg"
    },
  ];

  void handleMatch(int index) {
    final name = matchRequests[index]["name"];
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("You matched with $name!")),
    );
    setState(() {
      matchRequests.removeAt(index);
    });
  }

  void handleRegret(int index) {
    final name = matchRequests[index]["name"];
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("You skipped $name.")),
    );
    setState(() {
      matchRequests.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Match Requests"),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: matchRequests.isEmpty
          ? const Center(child: Text("No match requests yet."))
          : ListView.builder(
              itemCount: matchRequests.length,
              itemBuilder: (context, index) {
                final person = matchRequests[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(person["pic"] ?? ""),
                      radius: 25,
                    ),
                    title: Text(person["name"] ?? ""),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(person["bio"] ?? ""),
                        Text("Activity: ${person["activity"]}"),
                        Text("📍 ${person["distance"]}"),
                      ],
                    ),
                    isThreeLine: true,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProfileDetailScreen(
                            person: person,
                            onMatch: () => handleMatch(index),
                            onRegret: () => handleRegret(index),
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
