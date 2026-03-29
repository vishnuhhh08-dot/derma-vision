import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  final bool isDarkMode;
  final void Function(bool) onDarkModeToggle;

  const SettingsPage({
    super.key,
    required this.isDarkMode,
    required this.onDarkModeToggle,
  });

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Color(0xFF4A90E2),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            "Preferences",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),

          // ✅ Dark Mode Toggle
          SwitchListTile(
            title: const Text(
              "Dark Mode",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            value: widget.isDarkMode,
            onChanged: (value) {
              widget.onDarkModeToggle(value);
              setState(() {});
            },
            activeColor: Colors.brown,
          ),

          const Divider(),

          // ✅ Profile Button
          ListTile(
            leading: const Icon(Icons.person_outline, color: Colors.teal),
            title: const Text("Profile"),
            onTap: () => Navigator.pushNamed(context, '/profile'),
          ),

          // ✅ Privacy Policy Button
          ListTile(
            leading: const Icon(Icons.privacy_tip_outlined, color: Colors.teal),
            title: const Text("Privacy Policy"),
            onTap: () => Navigator.pushNamed(context, '/privacy-policy'),
          ),

          // ✅ Change Password
          ListTile(
            leading: const Icon(Icons.lock_outline, color: Colors.teal),
            title: const Text("Change Password"),
            onTap: () => Navigator.pushNamed(context, '/change-password'),
          ),

          // ✅ Help
          ListTile(
            leading: const Icon(Icons.help_outline, color: Colors.teal),
            title: const Text("Help"),
            onTap: () => Navigator.pushNamed(context, '/help'),
          ),

          // ✅ About
          ListTile(
            leading: const Icon(Icons.info_outline, color: Colors.teal),
            title: const Text("About"),
            onTap: () => Navigator.pushNamed(context, '/about'),
          ),
        ],
      ),
    );
  }
}