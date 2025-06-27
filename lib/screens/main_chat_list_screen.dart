import 'package:flutter/material.dart';
import 'chat_screen.dart'; // Import your chat screen

class MainChatListScreen extends StatelessWidget {
  final List<Map<String, String>> matchedPeople = [
    {
      "name": "Alice",
      "pic": "https://randomuser.me/api/portraits/women/1.jpg",
      "lastMessage": "Hey! Are you free for a walk tomorrow?"
    },
    {
      "name": "Raj",
      "pic": "https://randomuser.me/api/portraits/men/3.jpg",
      "lastMessage": "Let's catch up this weekend."
    },
    {
      "name": "John",
      "pic": "https://randomuser.me/api/portraits/men/2.jpg",
      "lastMessage": "I found a new badminton court nearby!"
    },
    {
      "name": "Sophia",
      "pic": "https://randomuser.me/api/portraits/women/4.jpg",
      "lastMessage": "Gym session was intense today 💪"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Your Matches")),
      body: Column(
        children: [
          Expanded(
            child: ListView.separated(
              itemCount: matchedPeople.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final person = matchedPeople[index];
                return InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ChatScreen(
                          chatPartnerName: person["name"]!,
                          chatPartnerPic: person["pic"]!,
                        ),
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundImage: NetworkImage(person["pic"]!),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                person["name"]!,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 18),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                person["lastMessage"] ?? "",
                                style: TextStyle(
                                  color: Colors.grey[600],
                                  fontSize: 14,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right, color: Colors.grey),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const Divider(height: 1),  // Divider below the last item
        ],
      ),
      backgroundColor: Colors.white,
    );
  }
}
