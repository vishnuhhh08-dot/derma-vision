import 'package:flutter/material.dart';


class SkinHealthPage extends StatelessWidget {
  const SkinHealthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      appBar: AppBar(
        title: const Text("Skin Health Tips"),
        backgroundColor: Color(0xFF4A90E2),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "🌿 Healthy Skin Care Routine",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              "Maintaining healthy skin requires consistent care, good nutrition, "
              "and protection from harmful elements. Your skin is your body’s "
              "first defense, so nurturing it properly helps maintain a youthful, "
              "glowing appearance and prevents many common skin problems.",
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 25),

            // Section 1
            _buildSection(
              title: "1. Daily Cleansing",
              description:
                  "Clean your face twice a day using a gentle cleanser suitable "
                  "for your skin type. Avoid harsh soaps that strip away natural oils. "
                  "Morning cleansing removes overnight buildup, while evening cleansing "
                  "removes dirt and makeup accumulated throughout the day.",
              icon: Icons.clean_hands,
            ),

            // Section 2
            _buildSection(
              title: "2. Moisturizing",
              description:
                  "After cleansing, apply a moisturizer to keep your skin hydrated. "
                  "Choose a lightweight lotion for oily skin or a richer cream for dry skin. "
                  "Hydrated skin stays soft, reduces irritation, and prevents early aging.",
              icon: Icons.water_drop,
            ),

            // Section 3
            _buildSection(
              title: "3. Sun Protection",
              description:
                  "Apply sunscreen with at least SPF 30 every morning—even indoors. "
                  "Sun exposure is the leading cause of wrinkles, dark spots, and skin cancer. "
                  "Reapply every two hours when outside.",
              icon: Icons.sunny,
            ),

            // Section 4
            _buildSection(
              title: "4. Eat Healthy & Stay Hydrated",
              description:
                  "Consume foods rich in antioxidants, vitamins A, C, and E. "
                  "Include leafy greens, nuts, fruits, and plenty of water. "
                  "A balanced diet helps repair skin tissues and maintain elasticity.",
              icon: Icons.local_dining,
            ),

            // Section 5
            _buildSection(
              title: "5. Get Enough Sleep",
              description:
                  "During sleep, your skin repairs itself. Lack of rest can cause dullness, "
                  "puffiness, and dark circles. Aim for 7–9 hours of good-quality sleep.",
              icon: Icons.bedtime,
            ),

            // Section 6
            _buildSection(
              title: "6. Avoid Smoking & Alcohol",
              description:
                  "Smoking and excessive alcohol dry out your skin and damage collagen. "
                  "Reducing or quitting these habits will visibly improve your skin’s glow and texture.",
              icon: Icons.no_drinks,
            ),

            // Section 7
            _buildSection(
              title: "7. Manage Stress",
              description:
                  "Chronic stress increases oil production and can trigger acne or rashes. "
                  "Practice yoga, meditation, or deep breathing to keep your mind calm and skin clear.",
              icon: Icons.self_improvement,
            ),

            const SizedBox(height: 30),
            Center(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.teal.shade100,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  "💧 Remember: Consistency is key! Good skin doesn’t happen overnight. "
                  "Stick to a routine and your skin will thank you.",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.teal,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required String description,
    required IconData icon,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 6, offset: Offset(2, 3)),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.teal, size: 32),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  description,
                  style: const TextStyle(fontSize: 15, height: 1.5),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}