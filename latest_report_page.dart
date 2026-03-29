import 'package:flutter/material.dart';

class LatestReportPage extends StatelessWidget {
  const LatestReportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FA),
      appBar: AppBar(
        title: const Text("Your Latest Skin Report"),
        backgroundColor: const Color(0xFF1565C0),
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            const Text(
              "AI Skin Scan Summary",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1565C0),
              ),
            ),
            const SizedBox(height: 10),
            _buildInfoCard(
              "Skin Type",
              "Combination Skin",
              Icons.face_retouching_natural,
              Colors.teal,
            ),
            _buildInfoCard(
              "Overall Health",
              "Healthy with minor dryness in cheeks area.",
              Icons.health_and_safety,
              Colors.green,
            ),
            _buildInfoCard(
              "Hydration Level",
              "Medium (58%)",
              Icons.water_drop,
              Colors.blueAccent,
            ),
            _buildInfoCard(
              "UV Exposure Risk",
              "Slightly high — recommended SPF usage.",
              Icons.wb_sunny,
              Colors.orange,
            ),
            const SizedBox(height: 20),
            const Text(
              "Detailed Analysis",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF424242),
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Your skin appears mostly healthy with good texture and tone. "
              "Minor dryness is detected in the cheek area, possibly due to "
              "insufficient moisture retention. Daily moisturizer use and "
              "SPF protection are recommended.",
              style: TextStyle(fontSize: 16, color: Colors.black87, height: 1.4),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
              label: const Text("Back to Dashboard"),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF4A90E2),
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(
      String title, String value, IconData icon, Color iconColor) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: iconColor.withOpacity(0.1),
          child: Icon(icon, color: iconColor),
        ),
        title: Text(title,
            style: const TextStyle(
                fontWeight: FontWeight.bold, color: Colors.black87)),
        subtitle: Text(value),
      ),
    );
  }
}