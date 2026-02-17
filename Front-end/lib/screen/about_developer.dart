import 'package:flutter/material.dart';

class AboutDeveloperScreen extends StatelessWidget {
  const AboutDeveloperScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("About Developer"),
        backgroundColor: Colors.deepPurple,
        elevation: 2,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 50,
                    backgroundImage: AssetImage('assets/img.png'), // replace with your image
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Basant Kumar",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  ),
                  const Text(
                    "Flutter Developer | Node.js | MongoDB | Full Stack Enthusiast",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              "About Me",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            const Text(
              "Hello! I'm Basant Kumar, a passionate Flutter developer currently pursuing "
                  "B.Tech in Computer Science Engineering from Indo Global College of Engineering. "
                  "I have hands-on experience in building mobile applications using Flutter, "
                  "Node.js, and MongoDB Atlas. My aim is to create modern, efficient, and user-friendly "
                  "applications that solve real-world problems.",
              style: TextStyle(fontSize: 15, color: Colors.black87, height: 1.5),
            ),
            const SizedBox(height: 20),
            const Text(
              "Contact Information",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            const ListTile(
              leading: Icon(Icons.email, color: Colors.deepPurple),
              title: Text("official.kbasant.me@gmail.com"),
            ),
            const ListTile(
              leading: Icon(Icons.link, color: Colors.deepPurple),
              title: Text("github.com/basant-dev1"),
            ),
            const ListTile(
              leading: Icon(Icons.link,color: Colors.deepPurple,),
              title: Text("https://basantkr.vercel.app/"),
            ),
            const ListTile(
              leading: Icon(Icons.location_on, color: Colors.deepPurple),
              title: Text("Kolkata, India"),
            ),
          ],
        ),
      ),
    );
  }
}
