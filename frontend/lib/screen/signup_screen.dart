import 'package:flutter/material.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {

  final _formKey = GlobalKey<FormState>();

  final TextEditingController userName = TextEditingController();
  final TextEditingController email = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("SignUp Form"), centerTitle: true),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: EdgeInsets.only(left: 20,right: 20),
          children: [
            SizedBox(height: 10),

            TextFormField(
              controller: userName,
              decoration: InputDecoration(
                labelText: "User Name",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  // borderSide: BorderSide(color: Colors.black)
                ),
              ),
              validator: (val){
                if(val == null || val.isEmpty){
                  return "Enter name";
                }
                else{
                  return null;
                }
              },
            ),

            SizedBox(height: 10),

            TextFormField(
              controller: email,
              decoration: InputDecoration(
                labelText: "Email",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  // borderSide: BorderSide(color: Colors.black)
                ),
              ),
              validator: (val){
                if(val == null || val.isEmpty){
                  return "Enter Email";
                }
                else{
                  return null;
                }
              },
            ),

            SizedBox(height: 10,),

            ElevatedButton(onPressed: (){
              if(_formKey.currentState!.validate()){
                print("User Name :- ${userName.text} , Email :- ${email.text}");
                // print("Email :- ${email.text}");
              }else{
                print("not validate");
              }
            },
                child: Text("SignUp"))

          ],
        ),
      ),
    );
  }
}
