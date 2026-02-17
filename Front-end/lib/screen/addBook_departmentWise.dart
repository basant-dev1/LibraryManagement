import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
// 👇 Import your book list screen here
import 'available_book.dart';


class AddBook extends StatefulWidget {
  const AddBook({super.key});

  @override
  State<AddBook> createState() => _AddBookState();
}

const List<String> departments = ["CSE", "CIVIL", "ME"];

class _AddBookState extends State<AddBook> {
  final TextEditingController _bookNameController = TextEditingController();
  final TextEditingController _authNameController = TextEditingController();
  String? selectedDept;
  bool _isLoading = false;

  Future<void> _uploadBook() async {
    if (selectedDept == null ||
        _bookNameController.text.isEmpty ||
        _authNameController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      var uri =
      Uri.parse("https://library-management-l9ve.onrender.com/Insert-Book");

      var response = await http.post(
        uri,
        headers: {"Content-Type": "application/json"},
        body: '''
        {
          "bookName": "${_bookNameController.text}",
          "authName": "${_authNameController.text}",
          "deptName": "$selectedDept"
        }
        ''',
      );

      setState(() {
        _isLoading = false;
      });

      if (response.statusCode == 201 || response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("✅ Book added successfully!")),
        );
        _bookNameController.clear();
        _authNameController.clear();
        setState(() {
          selectedDept = null;
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("❌ Failed (Status: ${response.statusCode})")),
        );
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("⚠️ Error: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Book"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Choose Department", style: TextStyle(fontSize: 20)),
            DropdownButton<String>(
              value: selectedDept,
              hint: const Text("Select Department"),
              isExpanded: true,
              items: departments.map((dept) {
                return DropdownMenuItem<String>(
                  value: dept,
                  child: Text(dept),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  selectedDept = newValue;
                });
              },
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _bookNameController,
              decoration: InputDecoration(
                labelText: "Book Name",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _authNameController,
              decoration: InputDecoration(
                labelText: "Author Name",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
            const SizedBox(height: 30),

            // ✅ Add Book Button
            Center(
              child: ElevatedButton.icon(
                onPressed: _isLoading ? null : _uploadBook,
                icon: const Icon(Icons.cloud_upload),
                label: _isLoading
                    ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                      color: Colors.white, strokeWidth: 2),
                )
                    : const Text("Add Book"),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(200, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // ✅ View All Books Button
            Center(
              child: TextButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) =>
                        const ApiExample()), // your screen name
                  );
                },
                icon: const Icon(Icons.list_alt),
                label: const Text(
                  "View All Books",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
