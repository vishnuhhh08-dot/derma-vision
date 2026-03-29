import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ReferDoctorPage extends StatelessWidget {
  const ReferDoctorPage({super.key});

  // 📞 Function to make a phone call
  Future<void> _launchPhone(BuildContext context, String phoneNumber) async {
    final Uri url = Uri.parse('tel:$phoneNumber');

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Unable to make phone call")),
      );
    }
  }

  // 📧 Function to open email
  Future<void> _launchEmail(BuildContext context, String email) async {
    final Uri url = Uri.parse('mailto:$email');

    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Unable to open email app")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    const mainColor = Color(0xFF00838F);
    const accentColor = Color(0xFF00ACC1);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: mainColor,
        title: const Text(
          "Refer Doctor",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      backgroundColor: Colors.white,
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            "Certified Dermatologists",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: mainColor,
            ),
          ),
          const SizedBox(height: 20),

          // 👩‍⚕ Doctor 1
          _buildDoctorCard(
            context: context,
            name: "Dr. Liwis",
            specialization: "Dermatologist, Chennai",
            phone: "+919943397972",
            email: "liwisnishanth2023@gmail.com",
            color: accentColor,
          ),

          // 👨‍⚕ Doctor 2
          _buildDoctorCard(
            context: context,
            name: "Dr. Karthik Raj",
            specialization: "Skin Specialist, Coimbatore",
            phone: "+919090912345",
            email: "karthik.skin@example.com",
            color: accentColor,
          ),

          // 👩‍⚕ Doctor 3
          _buildDoctorCard(
            context: context,
            name: "Dr. Meena Lakshmi",
            specialization: "Cosmetologist, Madurai",
            phone: "+919012345678",
            email: "meena.cosmo@example.com",
            color: accentColor,
          ),
        ],
      ),
    );
  }

  Widget _buildDoctorCard({
    required BuildContext context,
    required String name,
    required String specialization,
    required String phone,
    required String email,
    required Color color,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 20),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              specialization,
              style: const TextStyle(fontSize: 14, color: Colors.black54),
            ),
            const Divider(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    phone,
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w500),
                  ),
                ),
                Row(
                  children: [
                    IconButton(
                      onPressed: () => _launchPhone(context, phone),
                      icon: const Icon(Icons.phone, color: Colors.green),
                    ),
                    IconButton(
                      onPressed: () => _launchEmail(context, email),
                      icon: const Icon(Icons.email, color: Colors.blue),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
