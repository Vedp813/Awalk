import 'package:flutter/material.dart';

class InterestsScreen extends StatefulWidget {
  const InterestsScreen({super.key});

  @override
  State<InterestsScreen> createState() => _InterestsScreenState();
}

class _InterestsScreenState extends State<InterestsScreen> {
  final List<String> activities = ["Walking", "Badminton", "Gym"];
  String? selectedActivity;

  final Map<String, List<Map<String, String>>> activityMatches = {
    "Walking": [
      {
        "name": "Alice",
        "bio": "Evening walks only",
        "distance": "1.5 km",
        "pic": "https://randomuser.me/api/portraits/women/1.jpg"
      },
      {
        "name": "Raj",
        "bio": "Walk + Podcast = ❤️",
        "distance": "3 km",
        "pic": "https://randomuser.me/api/portraits/men/3.jpg"
      },
    ],
    "Badminton": [
      {
        "name": "John",
        "bio": "Loves morning games",
        "distance": "2 km",
        "pic": "https://randomuser.me/api/portraits/men/2.jpg"
      },
    ],
    "Gym": [
      {
        "name": "Sophia",
        "bio": "Lifts and lives 🏋️",
        "distance": "2.2 km",
        "pic": "https://randomuser.me/api/portraits/women/4.jpg"
      }
    ],
  };

  List<Map<String, String>> getFilteredPeople() {
    if (selectedActivity == null) {
      return activityMatches.values.expand((list) => list).toList();
    }
    return activityMatches[selectedActivity] ?? [];
  }

  // Used to track current people shown (modifies in-place)
  late List<Map<String, String>> peopleToShow;

  @override
  void initState() {
    super.initState();
    peopleToShow = getFilteredPeople();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    peopleToShow = getFilteredPeople();
  }

  void resetPeople() {
    setState(() {
      peopleToShow = getFilteredPeople();
    });
  }

  @override
  Widget build(BuildContext context) {
    final filteredPeople = getFilteredPeople();

    // If activity changed, reset people list
    if (filteredPeople.length != peopleToShow.length) {
      peopleToShow = List.from(filteredPeople);
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Choose Your Activity"),
        automaticallyImplyLeading: false,
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 12),
          // Activity filter chips
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: activities.length,
              itemBuilder: (context, index) {
                final activity = activities[index];
                final isSelected = activity == selectedActivity;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: ChoiceChip(
                    label: Text(activity),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() {
                        selectedActivity = isSelected ? null : activity;
                        resetPeople();
                      });
                    },
                    selectedColor: Colors.deepPurple.shade100,
                  ),
                );
              },
            ),
          ),
          const Divider(),
          // Swipe cards
          Expanded(
            child: peopleToShow.isEmpty
                ? const Center(child: Text("No matches found."))
                : ListView.builder(
                    itemCount: peopleToShow.length,
                    itemBuilder: (context, index) {
                      final person = peopleToShow[index];
                      return Dismissible(
                        key: UniqueKey(),
                        direction: DismissDirection.horizontal,
                        onDismissed: (direction) {
                          setState(() {
                            peopleToShow.removeAt(index);
                          });

                          if (direction == DismissDirection.endToStart) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content:
                                    Text("Skipped ${person["name"]}"),
                              ),
                            );
                          } else if (direction ==
                              DismissDirection.startToEnd) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content:
                                    Text("Matched with ${person["name"]}!"),
                              ),
                            );
                          }
                        },
                        background: Container(
                          color: Colors.green,
                          alignment: Alignment.centerLeft,
                          padding: const EdgeInsets.only(left: 20),
                          child: const Icon(Icons.check, color: Colors.white),
                        ),
                        secondaryBackground: Container(
                          color: Colors.red,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 20),
                          child: const Icon(Icons.close, color: Colors.white),
                        ),
                        child: Card(
                          margin: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundImage:
                                  NetworkImage(person["pic"] ?? ""),
                              radius: 25,
                            ),
                            title: Text(person["name"] ?? ""),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 4),
                                Text(person["bio"] ?? ""),
                                const SizedBox(height: 2),
                                Text("📍 ${person["distance"]}"),
                              ],
                            ),
                            trailing: Text(
                                selectedActivity ?? "Any", style: const TextStyle(fontSize: 12)),
                            isThreeLine: true,
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
