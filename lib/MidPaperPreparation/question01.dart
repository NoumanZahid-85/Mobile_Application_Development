import 'package:flutter/material.dart';

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({super.key});

  // Sample data – can be replaced with real user model later
  final String userName = "Alex Johnson";
  final String userBio =
      "Flutter developer & UI enthusiast. Love building beautiful apps.";
  final String profileImageUrl = "https://picsum.photos/200"; // placeholder

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("User Profile"),
        centerTitle: true, // optional but common
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Circular profile picture (errorBuilder = fallback if image fails)
            CircleAvatar(
              radius: 60,
              backgroundColor: Colors.grey.shade300,
              child: ClipOval(
                child: Image.network(
                  profileImageUrl,
                  width: 120,
                  height: 120,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      Icon(Icons.person, size: 60, color: Colors.grey.shade700),
                ),
              ),
            ),
            SizedBox(height: 20), // spacing
            // Name (bold)
            Text(
              userName,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            // Bio (normal text)
            Text(
              userBio,
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
