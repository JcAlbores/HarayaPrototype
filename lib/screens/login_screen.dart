import 'package:flutter/material.dart';
import 'signup_screen.dart';
import 'forgotpassword_screen.dart';
import 'home_screen.dart';


// ---------------- LOGIN SCREEN v5 ----------------
class LoginScreen extends StatefulWidget {
  final bool showLogoutMessage;
  const LoginScreen({
    super.key,
    this.showLogoutMessage = false,
    });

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

    if (widget.showLogoutMessage) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("You are logged out successfully"),
            duration: Duration(seconds: 2),
          ),
        );
      });
    }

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
      body: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: MediaQuery.of(context).size.height,
          ),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: IntrinsicHeight(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),

                  const Text(
                    'Welcome Back',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Login to continue',
                    style: TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 32),

                  // EMAIL FIELD
                  TextField(
                    controller: emailController,
                    onChanged: (_) {
                      if (emailError != null || credentialError != null) {
                        setState(() {
                          emailError = null;
                          credentialError = null;
                        });
                      }
                    },
                    decoration: InputDecoration(
                      labelText: 'Email Address',
                      errorText: emailError,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),


                  const SizedBox(height: 16),

                  // PASSWORD FIELD
                 
                  TextField(
                    controller: passwordController,
                    obscureText: _obscurePassword,
                    onChanged: (_) {
                      if (passwordError != null || credentialError != null) {
                        setState(() {
                          passwordError = null;
                          credentialError = null;
                        });
                      }
                    },
                    decoration: InputDecoration(
                      labelText: 'Password',
                      errorText: passwordError,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword ? Icons.visibility : Icons.visibility_off,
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

                  if (credentialError != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      credentialError!,
                      style: const TextStyle(color: Colors.red, fontSize: 13),
                    ),
                  ],


                  const SizedBox(height: 12),

                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ForgotPasswordScreen(),
                          ),
                        );
                      },
                      child: const Text('Forgot Password?'),
                    ),
                  ),

                  const SizedBox(height: 16),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFA25D34),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: validateLogin,
                      child: const Text(
                        'Login',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Don't have an account?"),
                      TextButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const SignupScreen(),
                            ),
                          );
                        },
                        child: const Text('Sign Up'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),

    );
  }
}