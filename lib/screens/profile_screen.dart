import 'package:flutter/material.dart';
import 'login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _showLogoutConfirmation(BuildContext context) {
  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      title: const Text("Logout confirmation"),
      content: const Text("Are you sure you want to logout?"),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFA25D34),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          onPressed: () {
            Navigator.pop(context);
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(builder: (_) => const LoginScreen()),
              (route) => false,
            );

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("You are logged out successfully"),
              ),
            );
          },
          child: const Text(
            "Confirm",
            style: TextStyle(
              color: Colors.white, // 👈 THIS FIXES IT
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    ),
  );
}


  Widget _profileItem({
    required IconData icon,
    required String label,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.black),
      title: Text(
        label,
        style: const TextStyle(fontSize: 16),
      ),
      onTap: onTap, // only logout uses this
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // ================= TOP BAR =================
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFF6F0),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Profile",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),

      // ================= BODY =================
      body: Column(
        children: [
          const SizedBox(height: 24),

          // ---- Avatar ----
          Container(
            height: 90,
            width: 90,
            decoration: BoxDecoration(
              color: const Color(0xFFFFF0E8),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.person_outline,
              size: 40,
              color: Colors.black,
            ),
          ),

          const SizedBox(height: 32),

          // ---- Profile Options ----
          _profileItem(
            icon: Icons.person_outline,
            label: "Account information",
          ),
          _profileItem(
            icon: Icons.credit_card,
            label: "Payment methods",
          ),
          _profileItem(
            icon: Icons.home_outlined,
            label: "Addresses",
          ),
          _profileItem(
            icon: Icons.settings_outlined,
            label: "Settings",
          ),

          //const Divider(height: 32),

          // ---- Logout (under settings) ----
          _profileItem(
            icon: Icons.logout,
            label: "Logout",
            onTap: () => _showLogoutConfirmation(context),
          ),
        ],
      ),
    );
  }
}
