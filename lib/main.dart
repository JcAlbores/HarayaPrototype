import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';


// Flutter prototype for Haraya e-commerce app
// Login, Signup, and Forgot Password Screens
// Color scheme: White, Black, #A25D34


void main() {
  runApp(const HarayaApp());
}

class HarayaApp extends StatelessWidget {
  const HarayaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Haraya',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFA25D34),
          primary: const Color(0xFFA25D34),
        ),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const SplashScreen(),
    );
  }
}


