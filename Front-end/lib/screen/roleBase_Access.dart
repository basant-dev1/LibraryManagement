// import 'package:flutter/material.dart';
// import 'signup_screen.dart';
//
// class RoleSelectionScreen extends StatelessWidget {
//   const RoleSelectionScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final roles = ["Admin", "Librarian", "Student"];
//
//     return Scaffold(
//       appBar: AppBar(title: const Text("Select Role")),
//       body: ListView.builder(
//         padding: const EdgeInsets.all(20),
//         itemCount: roles.length,
//         itemBuilder: (context, index) {
//           return Card(
//             child: ListTile(
//               title: Text(roles[index]),
//               trailing: const Icon(Icons.arrow_forward_ios),
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (_) => SignupScreen(role: roles[index].toLowerCase()),
//                   ),
//                 );
//               },
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
