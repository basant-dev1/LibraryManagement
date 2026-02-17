import 'package:flutter/material.dart';
import 'about_developer.dart';
import 'addBook_departmentWise.dart';
import 'available_book.dart';
import 'signup_screen.dart';


class LibrarianScreen extends StatelessWidget {
  const LibrarianScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Librarian Dashboard")),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.library_books, size: 50, color: Colors.white),
                  SizedBox(height: 10),
                  Text(
                    "Librarian Menu",
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: const Icon(Icons.person_add),
              title: const Text("Create Student Account"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const SignupScreen(
                      role: "student",
                      createdBy: "librarian",
                    ),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.book),
              title: const Text("Add New Book"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AddBook()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.list),
              title: const Text("View All Books"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ApiExample()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.developer_mode_sharp,color: Colors.deepPurple,),
              title: Text("About Developer"),
              onTap: (){
                Navigator.push(context, MaterialPageRoute(builder: (_)=>const AboutDeveloperScreen()));
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text("Logout"),
              onTap: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
            ),
          ],
        ),
      ),
      body: const Center(
        child: Text(
          "Welcome Librarian!\nUse the drawer to manage library tasks.",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
