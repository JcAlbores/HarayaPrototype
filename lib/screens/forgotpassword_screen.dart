import 'package:flutter/material.dart';
import 'login_screen.dart';


// ---------------- FORGOT PASSWORD SCREEN ----------------
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController emailController = TextEditingController();
  String? emailError;

  final RegExp emailRegex =
      RegExp(r"^[\w\.-]+@[\w\.-]+\.\w+$");

void validateReset() {
  setState(() {
    emailError = emailController.text.isEmpty
        ? "Email is required"
        : (!emailRegex.hasMatch(emailController.text)
            ? "Invalid email format"
            : null);
  });

  if (emailError != null) return;

  // Show confirmation feedback
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Reset link sent! Check your email."),
      duration: Duration(seconds: 2),
    ),
  );

  // Navigate back to Login after short delay
  Future.delayed(const Duration(seconds: 2), () {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  });
}


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const LoginScreen()),
            );
          }, //onPressed
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),

            const Text(
              "Reset Password",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 8),

            const Text(
              "Enter your email to receive a reset link.",
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 32),

            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: "Email Address",
                errorText: emailError,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 28),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: validateReset,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFA25D34),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "Send Reset Link",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                  );
                }, //onPressed end
                child: const Text("Back"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

