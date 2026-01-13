import 'package:flutter/material.dart';
import '../models/product.dart';
import 'ar_camera_screen.dart';

class ARIntroScreen extends StatelessWidget {
  final Product product;
  const ARIntroScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ---------- TOP BAR ----------
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Try it Live!",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),

      // ---------- BODY ----------
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // 🔹 CAMERA ICON PLACEHOLDER
            // 👉 Replace this Container with Image.asset(...) later
            // Example:
            // Image.asset("assets/images/camera_icon.png", height: 100),
            Container(
              height: 100,
              width: 100,
              decoration: BoxDecoration(
                color: Colors.black12,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(
                Icons.camera_alt,
                size: 50,
                color: Color(0xFFA25D34),
              ),
            ),

            const SizedBox(height: 32),

            const Text(
              "Welcome to Try it Live",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 12),

            const Text(
              "Visualize your heritage before you commit. "
              "To see these sacred designs on your skin, we need access "
              "to your camera to create the Augmented Reality experience.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.black54,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 40),

            // ---------- READY BUTTON ----------
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  _showARLoading(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "I am Ready!",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // ---------- PRIVACY POLICY (DISPLAY ONLY) ----------
            const Text(
              "Privacy Policy",
              style: TextStyle(
                decoration: TextDecoration.underline,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ---------- LOADING DIALOG ----------
  void _showARLoading(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) {
      return const _ARLoadingDialog();
    },
  );

  // Simulate AR setup delay
  Future.delayed(const Duration(seconds: 1), () {
    Navigator.pop(context); // close loading dialog

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ARCameraScreen(product: product),
      ),
    );
  });
}
}


class _ARLoadingDialog extends StatelessWidget {
  const _ARLoadingDialog();

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            CircularProgressIndicator(),
            SizedBox(height: 20),
            Text(
              "Preparing AR experience…",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
