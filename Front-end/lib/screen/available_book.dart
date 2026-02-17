import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ApiExample extends StatefulWidget {
  const ApiExample({super.key});

  @override
  State<ApiExample> createState() => _ApiExampleState();
}

class _ApiExampleState extends State<ApiExample> {
  List allBooks = [];
  List filteredBooks = [];
  String? selectedDept;
  bool isLoading = true; // Loading state

  // Department List
  final List<String> departments = ["All", "CSE", "CIVIL", "ME"];

  // Fetch Data from API
  Future<void> fetchData() async {
    try {
      setState(() {
        isLoading = true; // show loader
      });

      var url = Uri.parse("https://library-management-l9ve.onrender.com/book-list");
      var response = await http.get(url, headers: {"Accept": "application/json"});

      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        setState(() {
          allBooks = data["data"];
          filteredBooks = List.from(allBooks);
          isLoading = false; // hide loader
        });
      } else {
        print("Error : ${response.statusCode}");
        setState(() {
          isLoading = false;
        });
      }
    } catch (e) {
      print("Exception : $e");
      setState(() {
        isLoading = false;
      });
    }
  }

  // Filter Books by Department
  void filterBooks(String? department) {
    setState(() {
      selectedDept = department;
      if (department == null || department == "All") {
        filteredBooks = List.from(allBooks);
      } else {
        filteredBooks = allBooks.where((book) => book["dept"] == department).toList();
      }
    });
  }

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Available Books in Library"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: "Reload",
            onPressed: () {
              setState(() {
                // Reset all variables
                allBooks = [];
                filteredBooks = [];
                selectedDept = null;
                isLoading = true;

                // Fetch data again
                fetchData();
              });
            },
          )
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 10),

          // Department Filter Dropdown
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: DropdownButtonFormField<String>(
              value: selectedDept,
              hint: const Text("Select Your Branch"),
              decoration: InputDecoration(
                labelText: "Department",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              items: departments.map((dept) {
                return DropdownMenuItem<String>(
                  value: dept,
                  child: Text(dept),
                );
              }).toList(),
              onChanged: filterBooks,
            ),
          ),

          const SizedBox(height: 10),

          // Main Book Display Section
          Expanded(
            child: isLoading
                ? const Center(
              child: CircularProgressIndicator(),
            )
                : filteredBooks.isEmpty
                ? const Center(
              child: Text(
                "Book is not available",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
            )
                : GridView.builder(
              padding: const EdgeInsets.all(10),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 3 / 4,
              ),
              itemCount: filteredBooks.length,
              itemBuilder: (context, index) {
                final book = filteredBooks[index];
                final imageUrl = book["image"] ??
                    "https://cdn-icons-png.flaticon.com/512/2232/2232688.png";

                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    image: DecorationImage(
                      image: NetworkImage(imageUrl),
                      fit: BoxFit.cover,
                      colorFilter: ColorFilter.mode(
                        Colors.black.withOpacity(0.4),
                        BlendMode.darken,
                      ),
                    ),
                  ),
                  child: Stack(
                    children: [
                      Align(
                        alignment: Alignment.bottomLeft,
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.5),
                            borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(20),
                              bottomRight: Radius.circular(20),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "Book: ${book["book"]}",
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                "Author: ${book["auth"]}",
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                "Dept: ${book["dept"]}",
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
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
