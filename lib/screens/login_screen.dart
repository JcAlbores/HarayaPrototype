import 'package:flutter/material.dart';
import 'signup_screen.dart';
import 'forgotpassword_screen.dart';
import 'home_screen.dart';


// ---------------- LOGIN SCREEN v5 ----------------
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  String? emailError;
  String? passwordError;
  String? credentialError; // invalid credentials

  bool _obscurePassword = true;

  final String correctEmail = "test@test.com";
  final String correctPassword = "Test123!";

  final RegExp emailRegex =
      RegExp(r"^[\w\.-]+@[\w\.-]+\.\w+$"); // simple valid email pattern

  void validateLogin() {
    setState(() {
      credentialError = null; // reset credential error each time

      emailError = emailController.text.isEmpty
          ? "Email is required"
          : (!emailRegex.hasMatch(emailController.text)
              ? "Invalid email format"
              : null);

      passwordError = passwordController.text.isEmpty
          ? "Password is required"
          : null;
    });

    // If any required field has an error, stop here
    if (emailError != null || passwordError != null) return;

    // Check hardcoded credentials
    if (emailController.text != correctEmail ||
        passwordController.text != correctPassword) {
      setState(() {
        credentialError = "Invalid email or password";
      });
      return;
    }

    // If everything is correct:
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const HomeScreen(username: "John"),
      ),
    );

  }

  // v5 update to reset
  @override 
  void initState() {
    super.initState();
    // Reset all fields when returning to this screen
    emailController.clear();
    passwordController.clear();
    emailError = null;
    passwordError = null;
    credentialError = null;
  }

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            const Text(
              'Welcome Back',
              style: TextStyle(
                  fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black),
            ),
            const SizedBox(height: 8),
            const Text('Login to continue',
                style: TextStyle(color: Colors.black54)),
            const SizedBox(height: 32),

            // EMAIL FIELD
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: 'Email Address',
                errorText: emailError,
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),

            // PASSWORD FIELD
            TextField(
              controller: passwordController,
              obscureText: _obscurePassword,
              decoration: InputDecoration(
                labelText: 'Password',
                errorText: passwordError,
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscurePassword
                        ? Icons.visibility
                        : Icons.visibility_off,
                    color: Colors.black54,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                ),
              ),
            ),

            // INVALID CREDENTIALS MESSAGE
            if (credentialError != null) ...[
              const SizedBox(height: 8),
              Text(
                credentialError!,
                style: const TextStyle(color: Colors.red, fontSize: 13),
              ),
            ],

            const SizedBox(height: 12),

            // FORGOT PASSWORD
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const ForgotPasswordScreen()),
                  );
                },
                child: const Text('Forgot Password?'),
              ),
            ),

            const SizedBox(height: 16),

            // LOGIN BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFA25D34),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: validateLogin,
                child: const Text('Login',
                    style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),

            const SizedBox(height: 20),

            // SIGNUP LINK
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Don't have an account?"),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const SignupScreen()),
                    );
                  },
                  child: const Text('Sign Up'),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}