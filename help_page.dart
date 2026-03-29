import 'package:flutter/material.dart';

class HelpPage extends StatelessWidget {
  const HelpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Help & FAQ"),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            "Frequently Asked Questions",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          _buildFAQ(
            "1. How do I scan my skin?",
            "Go to the Dashboard and tap the Scan button. Use your camera to capture a clear image of your skin area.",
          ),
          _buildFAQ(
            "2. How accurate are the results?",
            "The analysis is powered by an AI model trained on dermatological data. It provides a prediction, not a medical diagnosis.",
          ),
          _buildFAQ(
            "3. Can I use this app offline?",
            "Some features like AI analysis may require internet access to communicate with our servers.",
          ),
          _buildFAQ(
            "4. How do I contact support?",
            "You can reach us via the Contact option in the About section or by emailing support@dermavision.ai.",
          ),
        ],
      ),
    );
  }

  Widget _buildFAQ(String question, String answer) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            question,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Colors.brown,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            answer,
            style: const TextStyle(fontSize: 15, color: Colors.black87),
          ),
        ],
      ),
    );
  }
}