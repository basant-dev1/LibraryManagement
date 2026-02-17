import 'package:flutter/material.dart';

import 'about_developer.dart';
import 'available_book.dart';
import 'main_screen.dart';

class DrawerScreen extends StatelessWidget {
  const DrawerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Library Dashboard"),
        backgroundColor: Colors.blueAccent,
      ),
      drawer: Drawer(
        child: Container(
          color: Colors.white,
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              // Drawer Header
              UserAccountsDrawerHeader(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.blueAccent, Colors.lightBlue],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                accountName: const Text(
                  "Basant Kumar",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                accountEmail: const Text("basant123@gmail.com"),
                currentAccountPicture: const CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 40, color: Colors.blueAccent),
                ),
              ),

              // Available Books
              ListTile(
                leading: const Icon(Icons.library_books, color: Colors.blueAccent),
                title: const Text("Available Books"),
                onTap: () {
                 Navigator.push(context, MaterialPageRoute(builder: (context)=> ApiExample()));
                },
              ),

              // Question Papers
              ListTile(
                leading: const Icon(Icons.picture_as_pdf, color: Colors.blueAccent),
                title: const Text("Question Papers"),
                onTap: () {
                  Navigator.pushNamed(context, '/questionPapers');
                },
              ),

              // Profile
              ListTile(
                leading: const Icon(Icons.person_outline, color: Colors.blueAccent),
                title: const Text("Profile"),
                onTap: () {
                  Navigator.pushNamed(context, '/profile');
                },
              ),

              // Settings
              ListTile(
                leading: const Icon(Icons.settings, color: Colors.blueAccent),
                title: const Text("Settings"),
                onTap: () {
                  Navigator.pushNamed(context, '/settings');
                },
              ),

              const Divider(),

              // Logout
              ListTile(
                leading: const Icon(Icons.logout, color: Colors.redAccent),
                title: const Text("Logout"),
                onTap: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => MainScreen()),
                        (route) => false,
                  );
                },
              ),


              ListTile(
                leading: const Icon(Icons.developer_mode_sharp, color: Colors.redAccent),
                title: const Text("About Developer"),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const AboutDeveloperScreen()),
                  );
                },
              ),

            ],
          ),
        ),
      ),

      // Main Screen Body
      body: const Center(
        child: Text(
          "Welcome to Library App",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
