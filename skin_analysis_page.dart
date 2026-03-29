import 'package:flutter/material.dart';

class SkinAnalysisPage extends StatelessWidget {
  const SkinAnalysisPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Skin Analysis Report"),
        centerTitle: true,
        backgroundColor: Color(0xFF4A90E2),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 📊 Summary Card
            _buildCard(
              title: "AI Scan Summary",
              icon: Icons.analytics_outlined,
              color: Colors.teal.shade100,
              content:
                  "Our AI detected mild dryness in your T-zone and minimal pigmentation near the cheeks. "
                  "Overall, your skin health is stable, with a hydration score of 78%.",
            ),
            const SizedBox(height: 16),

            // 🧴 Skin Type Card
            _buildCard(
              title: "Your Skin Type",
              icon: Icons.face_retouching_natural,
              color: Colors.orange.shade100,
              content:
                  "You have a *Combination Skin Type* — oily around the nose and forehead but dry on the cheeks. "
                  "Use a gentle cleanser and oil-free moisturizer to balance your skin tone.",
            ),
            const SizedBox(height: 16),

            // ⚠ Detected Issues
            _buildCard(
              title: "Detected Concerns",
              icon: Icons.warning_amber_rounded,
              color: Colors.red.shade100,
              content:
                  "- Mild pigmentation around the cheek area.\n"
                  "- Early signs of dehydration.\n"
                  "- Slight dark circles under the eyes.\n"
                  "- Low elasticity in upper forehead region.",
            ),
            const SizedBox(height: 16),

            // 💡 Recommendations
            _buildCard(
              title: "Recommended Actions",
              icon: Icons.tips_and_updates,
              color: Colors.green.shade100,
              content:
                  "1. Apply a *hydrating serum* daily.\n"
                  "2. Use *broad-spectrum SPF 50* sunscreen every morning.\n"
                  "3. Follow a balanced diet rich in antioxidants.\n"
                  "4. Include *Vitamin C* and *Niacinamide* products in your routine.\n"
                  "5. Drink 2.5L of water per day for skin moisture.",
            ),
            const SizedBox(height: 16),

            // 🧠 Insights
            _buildCard(
              title: "AI Insights",
              icon: Icons.auto_graph,
              color: Colors.blue.shade100,
              content:
                  "Your skin shows consistent improvement compared to your last scan (up by 9%). "
                  "Continue your current skincare routine for another 2 weeks and re-scan for updated insights.",
            ),
            const SizedBox(height: 20),

            // 📅 Re-scan Button
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content:
                          Text("📸 Re-scan feature coming soon! Stay tuned."),
                      backgroundColor: Color(0xFF4A90E2),
                    ),
                  );
                },
                icon: const Icon(Icons.camera_alt_outlined),
                label: const Text("Re-Scan Skin"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF4A90E2),
                  padding: const EdgeInsets.symmetric(
                      vertical: 14, horizontal: 24),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard({
    required String title,
    required String content,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.4),
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Colors.teal, size: 26),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              content,
              style: const TextStyle(
                fontSize: 16,
                height: 1.5,
                color: Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }
}