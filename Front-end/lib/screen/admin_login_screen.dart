// import 'package:flutter/material.dart';
// import 'package:library_management/screen/addBook_departmentWise.dart';
//
// class AdminLoginScreen extends StatefulWidget {
//   const AdminLoginScreen({super.key});
//
//   @override
//   State<AdminLoginScreen> createState() => _AdminLoginScreen();
// }
//
// class _AdminLoginScreen extends State<AdminLoginScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController mail = TextEditingController();
//   final TextEditingController pass = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[100],
//       appBar: AppBar(
//         title: const Text(
//           "Welcome Back",
//           style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
//         ),
//         centerTitle: true,
//         backgroundColor: Colors.blueGrey,
//         elevation: 4,
//       ),
//       body: Center(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
//           child: Form(
//             key: _formKey,
//             child: Column(
//               children: [
//                 const Text(
//                   "Admin Login",
//                   style: TextStyle(
//                     fontSize: 26,
//                     fontWeight: FontWeight.bold,
//                     color: Colors.blueGrey,
//                   ),
//                 ),
//                 const SizedBox(height: 30),
//
//                 // Email/Phone Field
//                 TextFormField(
//                   controller: mail,
//                   decoration: InputDecoration(
//                     prefixIcon: const Icon(Icons.email_outlined),
//                     labelText: "Email or Phone",
//                     labelStyle: const TextStyle(color: Colors.blueGrey),
//                     filled: true,
//                     fillColor: Colors.white,
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(15),
//                       borderSide:
//                       const BorderSide(color: Colors.blueGrey, width: 1),
//                     ),
//                     focusedBorder: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(15),
//                       borderSide:
//                       const BorderSide(color: Colors.blueGrey, width: 2),
//                     ),
//                   ),
//                   validator: (val) {
//                     if (val == null || val.isEmpty) {
//                       return ("Enter details");
//                     } else {
//                       return null;
//                     }
//                   },
//                 ),
//
//                 const SizedBox(height: 15),
//
//                 // Password Field
//                 TextFormField(
//                   controller: pass,
//                   obscureText: true,
//                   decoration: InputDecoration(
//                     prefixIcon: const Icon(Icons.lock_outline),
//                     labelText: "Password",
//                     labelStyle: const TextStyle(color: Colors.blueGrey),
//                     filled: true,
//                     fillColor: Colors.white,
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(15),
//                       borderSide:
//                       const BorderSide(color: Colors.blueGrey, width: 1),
//                     ),
//                     focusedBorder: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(15),
//                       borderSide:
//                       const BorderSide(color: Colors.blueGrey, width: 2),
//                     ),
//                   ),
//                   validator: (val) {
//                     if (val == null || val.isEmpty) {
//                       return ("Enter details");
//                     } else {
//                       return null;
//                     }
//                   },
//                 ),
//
//                 const SizedBox(height: 25),
//
//                 // Login Button
//                 SizedBox(
//                   width: double.infinity,
//                   height: 50,
//                   child: ElevatedButton(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.blueGrey,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       elevation: 3,
//                     ),
//                     onPressed: () {
//                       if (_formKey.currentState!.validate()) {
//                         print(mail.text);
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                               builder: (context) => const AddBook()),
//                         );
//                       }
//                     },
//                     child: const Text(
//                       "Log In",
//                       style: TextStyle(fontSize: 18, color: Colors.white),
//                     ),
//                   ),
//                 ),
//
//                 const SizedBox(height: 15),
//
//                 // Forgot Password / Sign Up Texts
//                 TextButton(
//                   onPressed: () {},
//                   child: const Text(
//                     "Forgot Password?",
//                     style: TextStyle(color: Colors.blueGrey),
//                   ),
//                 ),
//
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     const Text("Don’t have an account? "),
//                     TextButton(
//                       onPressed: () {},
//                       child: const Text(
//                         "Sign Up",
//                         style: TextStyle(
//                           color: Colors.blueGrey,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ],
//                 )
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
