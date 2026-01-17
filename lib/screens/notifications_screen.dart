import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Notifications")),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.local_shipping),
            title: Text("Order #HRY-1768631291023 shipped"),
            subtitle: Text("Your tattoo is on the way"),
          ),
          ListTile(
            leading: Icon(Icons.check_circle),
            title: Text("Order #HRY-1768631291018 delivered"),
            subtitle: Text("We hope you love it!"),
          ),
        ],
      ),
    );
  }
}
