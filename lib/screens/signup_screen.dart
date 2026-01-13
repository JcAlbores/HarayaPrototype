import 'package:flutter/material.dart';
import 'login_screen.dart';

// ---------------- SIGNUP SCREEN v4 ----------------
class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  String? fullNameError;
  String? emailError;
  String? passwordError;
  String? confirmPasswordError;
  String? confirmPasswordValid;

  //for password requirements
  String? passwordSpecificError(String password) {
    if (password.isEmpty) return "Password is required";
    if (password.length < 8) return "Must be at least 8 characters";
    if (!RegExp(r"[A-Z]").hasMatch(password)) return "Must contain an uppercase letter";
    if (!RegExp(r"[a-z]").hasMatch(password)) return "Must contain a lowercase letter";
    if (!RegExp(r"\d").hasMatch(password)) return "Must contain a number";
    if (!RegExp(r"[!@#\$%\^&\*.,?]").hasMatch(password)) return "Must contain a special character";
    return null;
  }

  //for live checklist password requirements
  bool hasUppercase = false;
  bool hasLowercase = false;
  bool hasNumber = false;
  bool hasSpecial = false;
  bool hasMinLength = false;



  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  final RegExp emailRegex =
      RegExp(r"^[\w\.-]+@[\w\.-]+\.\w+$");

  final RegExp passwordRegex = RegExp(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[!@#\$%\^&\*.,?]).{8,}$');

  bool isFullNameValid = false;
  bool isEmailValid = false;
  bool isPasswordValid = false;
  bool isConfirmPasswordValid = false;

void validateSignup() {
  setState(() {
    // FULL NAME
    fullNameError = fullNameController.text.isEmpty
        ? "Full name is required"
        : null;
    isFullNameValid = fullNameError == null;

    // EMAIL
    emailError = emailController.text.isEmpty
        ? "Email is required"
        : (!emailRegex.hasMatch(emailController.text)
            ? "Invalid email format"
            : null);
    isEmailValid = emailError == null;

    // PASSWORD (strength still handled by your checklist)
    passwordError = passwordController.text.isEmpty
        ? "Password is required"
        : (!isPasswordValid
            ? "Password does not meet strength requirements"
            : null);

    // CONFIRM PASSWORD
    confirmPasswordError = confirmPasswordController.text.isEmpty
        ? "Confirm password is required"
        : (confirmPasswordController.text != passwordController.text
            ? "Passwords do not match"
            : null);
    isConfirmPasswordValid = confirmPasswordError == null;
  });

  // stop if any error
  if (fullNameError != null ||
      emailError != null ||
      passwordError != null ||
      confirmPasswordError != null) {
    return;
  }

  // If everything is valid — show success feedback
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(
      content: Text("Account created successfully!"),
      duration: Duration(seconds: 2),
    ),
  );

  // Navigate back to login after snackbar
  Future.delayed(const Duration(seconds: 2), () {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  });
}


  // Helper: green check icon
  Widget? validIcon(bool isValid) {
    return isValid
        ? const Icon(Icons.check_circle, color: Colors.green)
        : null;
  }

  // Helper widget for checklist items
  Widget checklistItem(String text, bool conditionMet) {
  return Row(
    children: [
      Icon(
        conditionMet ? Icons.check_circle : Icons.circle_outlined,
        color: conditionMet ? Colors.green : Colors.grey,
        size: 18,
      ),
      const SizedBox(width: 6),
      Text(
        text,
        style: TextStyle(
          fontSize: 13,
          color: conditionMet ? Colors.green : Colors.grey[700],
        ),
      ),
    ],
  );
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
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: ListView(
          children: [
            const Text(
              "Create Account",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 24),

            // FULL NAME
            TextField(
              controller: fullNameController,
              decoration: InputDecoration(
                labelText: "Full Name",
                errorText: fullNameError,
                suffixIcon: validIcon(isFullNameValid),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              onChanged: (_) {
                setState(() {
                  isFullNameValid = fullNameController.text.isNotEmpty;
                  fullNameError =
                      isFullNameValid ? null : fullNameError;
                });
              },
            ),
            const SizedBox(height: 16),

            // EMAIL
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: "Email Address",
                errorText: emailError,
                suffixIcon: validIcon(isEmailValid),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),

              onChanged: (_) {
                setState(() {
                  if (emailController.text.isEmpty) {
                    isEmailValid = false;
                    emailError = "Email is required";
                  } else if (!emailRegex.hasMatch(emailController.text)) {
                    isEmailValid = false;
                    emailError = "Invalid email format";
                  } else {
                    isEmailValid = true;
                    emailError = null; // clear error immediately
                  }
                });
              }, //on changed end

            ),
            const SizedBox(height: 16),

            // PASSWORD
            TextField(
              controller: passwordController,
              obscureText: _obscurePassword,

              decoration: InputDecoration(
                labelText: "Password",
                errorText: passwordError,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                suffixIcon: IconButton(
                  icon: Icon(_obscurePassword
                      ? Icons.visibility
                      : Icons.visibility_off),
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                ),
              ),

              // onChanged: (_) {
              //   setState(() {
              //     passwordError = passwordSpecificError(passwordController.text);
              //     isPasswordValid = passwordError == null;
              //   });
              // }, //end on changed

              onChanged: (value) {
                setState(() {
                  hasUppercase = RegExp(r'[A-Z]').hasMatch(value);
                  hasLowercase = RegExp(r'[a-z]').hasMatch(value);
                  hasNumber = RegExp(r'\d').hasMatch(value);
                  hasSpecial = RegExp(r'[!@#\$%\^&\*.,?]').hasMatch(value);
                  hasMinLength = value.length >= 8;

                  // Set password validity
                  isPasswordValid = hasUppercase &&
                                    hasLowercase &&
                                    hasNumber &&
                                    hasSpecial &&
                                    hasMinLength;

                  // Clear or set error
                  passwordError = isPasswordValid ? null : "Password is not strong enough";
                });
              }, //onChaned end


            ),

            //new:
            const SizedBox(height: 6),
            //old requirements checklist
            // const Text(
            //   "Password must include:\n• 8+ characters\n• Uppercase & lowercase\n• A number\n• A special character",
            //   style: TextStyle(fontSize: 12, color: Colors.black54, height: 1.4),
            // ),
            // const SizedBox(height: 16),
            //new list:
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                checklistItem("At least 8 characters", hasMinLength),
                checklistItem("At least one uppercase letter", hasUppercase),
                checklistItem("At least one lowercase letter", hasLowercase),
                checklistItem("At least one number", hasNumber),
                checklistItem("At least one special character", hasSpecial),
              ],
            ),
            const SizedBox(height: 16),


            // CONFIRM PASSWORD
            TextField(
              controller: confirmPasswordController,
              obscureText: _obscureConfirmPassword,
             
              decoration: InputDecoration(
                labelText: "Confirm Password",
                errorText: confirmPasswordError,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                suffixIcon: IconButton(
                  icon: Icon(_obscureConfirmPassword
                      ? Icons.visibility
                      : Icons.visibility_off),
                  onPressed: () {
                    setState(() {
                      _obscureConfirmPassword =
                          !_obscureConfirmPassword;
                    });
                  },
                ),
              ),


              // onChanged: (_) {
              //   setState(() {
              //     confirmPasswordError =
              //         confirmPasswordController.text == passwordController.text &&
              //         confirmPasswordController.text.isNotEmpty
              //             ? null
              //             : "Passwords do not match";

              //     isConfirmPasswordValid = confirmPasswordError == null;
              //   });
              // },

              onChanged: (_) {
                setState(() {
                  if (confirmPasswordController.text.isEmpty) {
                    confirmPasswordError = "Confirm password is required";
                    isConfirmPasswordValid = false;
                  } else if (confirmPasswordController.text != passwordController.text) {
                    confirmPasswordError = "Passwords do not match";
                    isConfirmPasswordValid = false;
                  } else {
                    confirmPasswordError = null; // no error anymore
                    confirmPasswordValid = "Passwords match";
                    isConfirmPasswordValid = true;
                  }
                });
              },

            ),
                          // SUCCESS MESSAGE (always appears when valid)
              if (isConfirmPasswordValid)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Row(
                    children: const [
                      Icon(Icons.check_circle, color: Colors.green, size: 18),
                      SizedBox(width: 6),
                      Text(
                        "Passwords match",
                        style: TextStyle(color: Colors.green, fontSize: 13),
                      ),
                    ],
                  ),
                ),



            const SizedBox(height: 24),
            //successful validation message below
         
            const SizedBox(height: 6),

        



            // SIGNUP BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: validateSignup,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFA25D34),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "Sign Up",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // BACK BUTTON UNDER SIGN UP
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const LoginScreen()),
                  );
                },
                child: const Text("Back"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}