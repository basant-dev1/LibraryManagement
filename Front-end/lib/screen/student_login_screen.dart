import 'package:flutter/material.dart';
import 'package:library_management/screen/addBook_departmentWise.dart';
import 'package:library_management/screen/signup_screen.dart';
import 'package:http/http.dart' as http;

import 'available_book.dart';

class StudentLoginScreen extends StatefulWidget {
  const StudentLoginScreen({super.key});

  @override
  State<StudentLoginScreen> createState() => _StudentLoginScreen();
}

class _StudentLoginScreen extends State<StudentLoginScreen> {

  final _formKey = GlobalKey<FormState>();
  final TextEditingController mail = TextEditingController();
  final TextEditingController pass = TextEditingController();



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Welcome Back"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.only(left: 40, right: 40),
          children: [
            SizedBox(height: 10),
            TextFormField(
              controller: mail,
              decoration: InputDecoration(
                labelText: "Email Or Phone",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              validator: (val){
                if(val == null || val.isEmpty){
                  return ("enter details");
                }
                else{
                 return null;
                }
              },
            ),

            SizedBox(height: 10),

            TextFormField(
              decoration: InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              validator: (val){
               if(val == null || val.isEmpty){
                 return("enter details");
               }else{
                 return null;
               }

              },
            ),
            SizedBox(height: 10,),

            ElevatedButton(onPressed: (){
              if(_formKey.currentState!.validate()){
                print(mail.text);
                Navigator.push(context, MaterialPageRoute(builder: (context)=>AddBook(),),);


              }
            },
                child: Text("LogIn"))

          ],
        ),
      ),

      // Center(
      //   child: Column(
      //     mainAxisAlignment: MainAxisAlignment.center,
      //     children: [
      //       Text("Student"),
      //       Container(
      //         decoration: BoxDecoration(borderRadius: BorderRadius.circular(500),color: Colors.grey),
      //         padding: EdgeInsets.all(10),
      //         height: 500,
      //         width: 500,
      //         // color: Colors.grey,
      //         child: Form(
      //           child: Column(
      //             children: [
      //               Image.asset("assets/img.png"),
      //
      //               SizedBox(height: 10),
      //               TextFormField(
      //                 keyboardType: TextInputType.number,
      //                 decoration: InputDecoration(
      //                   prefixIcon: Icon(Icons.numbers),
      //                   hintText: "Id No",
      //                   border: OutlineInputBorder(
      //                     borderRadius: BorderRadius.circular(20),
      //                   ),
      //                 ),
      //               ),
      //
      //               SizedBox(height: 10),
      //               TextFormField(
      //                 keyboardType: TextInputType.number,
      //                 decoration: InputDecoration(
      //                   prefixIcon: Icon(Icons.numbers),
      //                   hintText: "Roll No",
      //                   border: OutlineInputBorder(
      //                     borderRadius: BorderRadius.circular(20),
      //                   ),
      //                 ),
      //               ),
      //
      //               SizedBox(height: 10),
      //
      //               TextFormField(
      //                 decoration: InputDecoration(
      //                   hintText: "Branch",
      //                   border: OutlineInputBorder(
      //                     borderRadius: BorderRadius.circular(20),
      //                   ),
      //                 ),
      //               ),
      //
      //               SizedBox(height: 10),
      //
      //               ElevatedButton(
      //                 onPressed: () {},
      //                 child: Text("LogIn", style: TextStyle(fontSize: 40)),
      //               ),
      //               Text("if you don't have an account",style: TextStyle(fontSize:18),),
      //               TextButton(onPressed: (){
      //                 Navigator.push(context, MaterialPageRoute(builder: (context)=> SignUpScreen()));
      //               },
      //                 child: Text("Create Account",style: TextStyle(fontSize:20),),),
      //
      //
      //
      //             ],
      //           ),
      //         ),
      //       ),
      //     ],
      //   ),
      // ),
    );
  }
}
