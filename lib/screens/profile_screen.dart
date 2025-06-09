import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String name = "Ved";
  int age = 23;
  String bio = "Ved likes to dance";
  String phoneNumber = "1234567891";
  int radius = 10;
  String location = "Los Angeles, CA";
  String profilePicUrl = "https://your-cloud-url.com/ved.png";

  File? _localProfileImage;

  final List<String> availableActivities = [
    "Badminton", "Cricket", "Walking", "Tennis", "Gym", "Cycling", "Football"
  ];
  List<String> selectedActivities = ["Badminton", "Cricket", "Walking"];

  void _editProfile() {
    final nameController = TextEditingController(text: name);
    final ageController = TextEditingController(text: age.toString());
    final bioController = TextEditingController(text: bio);
    final phoneController = TextEditingController(text: phoneNumber);
    final radiusController = TextEditingController(text: radius.toString());
    final locationController = TextEditingController(text: location);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Edit Profile"),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(controller: nameController, decoration: const InputDecoration(labelText: "Name")),
              TextField(controller: ageController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: "Age")),
              TextField(controller: bioController, decoration: const InputDecoration(labelText: "Bio")),
              TextField(controller: phoneController, keyboardType: TextInputType.phone, decoration: const InputDecoration(labelText: "Phone Number")),
              TextField(controller: locationController, decoration: const InputDecoration(labelText: "Location")),
              TextField(controller: radiusController, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: "Radius (km)")),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                name = nameController.text;
                age = int.tryParse(ageController.text) ?? age;
                bio = bioController.text;
                phoneNumber = phoneController.text;
                location = locationController.text;
                radius = int.tryParse(radiusController.text) ?? radius;
              });
              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  Future<void> _editProfilePic() async {
    final picker = ImagePicker();

    showModalBottomSheet(
      context: context,
      builder: (context) => Wrap(
        children: [
          ListTile(
            leading: const Icon(Icons.camera_alt),
            title: const Text('Take a Photo'),
            onTap: () async {
              Navigator.pop(context);
              final pickedFile = await picker.pickImage(source: ImageSource.camera, imageQuality: 70);
              if (pickedFile != null) {
                setState(() {
                  _localProfileImage = File(pickedFile.path);
                });
              }
            },
          ),
          ListTile(
            leading: const Icon(Icons.photo_library),
            title: const Text('Choose from Gallery'),
            onTap: () async {
              Navigator.pop(context);
              final pickedFile = await picker.pickImage(source: ImageSource.gallery, imageQuality: 70);
              if (pickedFile != null) {
                setState(() {
                  _localProfileImage = File(pickedFile.path);
                });
              }
            },
          ),
        ],
      ),
    );
  }

  void _toggleActivity(String activity) {
    setState(() {
      if (selectedActivities.contains(activity)) {
        selectedActivities.remove(activity);
      } else {
        if (selectedActivities.length < 3) {
          selectedActivities.add(activity);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("You can only select 3 activities")),
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profile"),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: Colors.black),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit, color: Colors.black),
            onPressed: _editProfile,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          children: [
            const SizedBox(height: 16),
            GestureDetector(
              onTap: _editProfilePic,
              child: CircleAvatar(
                radius: 60,
                backgroundImage: _localProfileImage != null
                    ? FileImage(_localProfileImage!)
                    : NetworkImage(profilePicUrl) as ImageProvider,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              "$name, $age",
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            Text(location, style: const TextStyle(color: Colors.grey)),
            Text("Phone: $phoneNumber", style: const TextStyle(color: Colors.grey)),
            Text("Search Radius: $radius km", style: const TextStyle(color: Colors.grey)),
            const SizedBox(height: 12),
            const Divider(),
            Align(
              alignment: Alignment.centerLeft,
              child: Text("Bio", style: Theme.of(context).textTheme.titleMedium),
            ),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(bio, style: const TextStyle(fontSize: 16)),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text("Select Interests", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)),
                Text("Max 3", style: TextStyle(color: Colors.deepPurple)),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: availableActivities.map((activity) {
                final isSelected = selectedActivities.contains(activity);
                return FilterChip(
                  label: Text(activity),
                  selected: isSelected,
                  selectedColor: Colors.deepPurple.shade100,
                  onSelected: (_) => _toggleActivity(activity),
                );
              }).toList(),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
