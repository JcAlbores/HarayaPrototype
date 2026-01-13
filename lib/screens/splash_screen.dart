import 'package:flutter/material.dart';
import 'intro_screen.dart';


// ---------------- SPLASH / LOADING SCREEN ----------------
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 5000), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const IntroScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // SAMPLE PNG LOGO (replace with your own asset)
            Image.asset(
              'assets/images/haraya_logo.png', // make sure this file exists
              height: 200,
            ),
            // const SizedBox(height: 20),
            const Text('haraya', style: TextStyle(fontSize: 35, fontWeight: FontWeight.w500)),
            const SizedBox(height: 30),
            const Text('Wear your story.', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w300)),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}