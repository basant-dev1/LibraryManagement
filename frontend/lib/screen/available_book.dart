import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

// void main() {
//   runApp(ApiExample());
// }

class ApiExample extends StatefulWidget {
  const ApiExample({super.key});

  @override
  State<ApiExample> createState() => _ApiExampleState();
}

class _ApiExampleState extends State<ApiExample> {
  List posts = []; // store fetched data here

  Future<void> fetchdata() async {
    try {
      var url = Uri.parse("https://library-management-l9ve.onrender.com/book-list");
      var response = await http.get(
        url,
        headers: {"Accept": "application/json"},
      );
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body);
        setState(() {
          posts = data["data"]; // update UI with API data
        });
      } else {
        print("Error : ${response.statusCode}");
      }
    } catch (e) {
      print("exception : $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: Text("API Example")),
        body: Column(
          children: [
            ElevatedButton(
              onPressed: fetchdata,
              child: Text("Get Data"),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: posts.length,
                itemBuilder: (context, index) {
                  return Container(
                    padding: EdgeInsets.all(10),
                    height: 150,
                    child: ListTile(
                      // leading:Text(posts[index]["_id"].toString(),style: TextStyle(color: Colors.black,fontSize: 25),),
                      title: Text("Book Name :- ${posts[index]["book"]}",style: TextStyle(fontSize: 20),),
                      subtitle: Text("Author Name :- ${posts[index]["auth"]}",style: TextStyle(fontSize: 20),),
                      // trailing: Text(posts[index]["userId"].toString()),
                      tileColor: Colors.red,
                      textColor: Colors.white,
                      shape: OutlineInputBorder(borderSide: BorderSide(width: 5),borderRadius: BorderRadius.circular(50)),

                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
