import 'package:flutter/material.dart';

class InterestsScreen extends StatefulWidget {
  const InterestsScreen({super.key});

  @override
  State<InterestsScreen> createState() => _InterestsScreenState();
}

class _InterestsScreenState extends State<InterestsScreen> {
  final List<String> activities = [
    "Walking", "Badminton", "Gym", "Tennis", "Cycling"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Choose Your Activity")),
      body: ListView.builder(
        itemCount: activities.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              title: Text(activities[index]),
              onTap: () {
                // You can save the selected activity and navigate to matches
              },
            ),
          );
        },
      ),
    );
  }
}