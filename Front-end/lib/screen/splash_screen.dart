import 'package:flutter/material.dart';

import 'main_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MainScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        height: double.infinity,
        child: Stack(
          children: [
            // Background Image
            Positioned.fill(
              child: FittedBox(
                fit: BoxFit.cover,
                child: Image.asset("assets/bg_image.jpg",
                  height: MediaQuery.of(context).size.height,
                ),
              ),
            ),
            // Overlay Widgets (e.g., logo, text, etc.)
            Positioned(
              top: 50,
              left: 0,
              right: 0,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // You can add an image/logo here
                  // Image.asset('', width: 150), // Add your logo here
                  const SizedBox(height: 20),
                  // Add any text widget
                  const Text(
                    "Find Your Best",
                    style: TextStyle(
                      fontSize: 24,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Add a loading indicator (optional)
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
