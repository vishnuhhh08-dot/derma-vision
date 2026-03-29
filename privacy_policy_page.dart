import 'package:flutter/material.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy Policy'),
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Text(
            'This Privacy Policy explains how Derma Vision collects, uses, and protects your information.\n\n'
            '1️⃣ We do not share your personal data with third parties.\n\n'
            '2️⃣ Images are used only for skin disease analysis within the app.\n\n'
            '3️⃣ You can delete your data anytime through the app settings.\n\n'
            '4️⃣ All user information is securely stored and encrypted.\n\n'
            'By using the app, you agree to this policy.',
            style: TextStyle(fontSize: 16, height: 1.5),
          ),
        ),
      ),
    );
  }
}