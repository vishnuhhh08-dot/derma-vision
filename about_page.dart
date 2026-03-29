import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About Derma Scan'),
        backgroundColor: const Color(0xFF1976D2),
        centerTitle: true,
      ),
      backgroundColor: const Color(0xFFF4F6F8),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              "Derma Scan",
              style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1976D2)),
            ),
            SizedBox(height: 10),
            Text(
              "Derma Scan is an AI-powered mobile app that helps users analyze their skin condition using real-time camera scanning. "
              "It identifies common skin defects, provides reports, and allows saving scan results for medical review.",
              style: TextStyle(fontSize: 16, color: Colors.black87),
            ),
            SizedBox(height: 25),
            Text(
              "Developed by:",
              style: TextStyle(
                  fontWeight: FontWeight.bold, color: Colors.black87),
            ),
            Text(
              "Team DermaScan © 2025",
              style: TextStyle(color: Colors.black54),
            ),
            SizedBox(height: 25),
            Text(
              "Version: 1.0.0",
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}