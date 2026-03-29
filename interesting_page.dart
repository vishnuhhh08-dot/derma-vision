import 'package:flutter/material.dart';

class InterestingPage extends StatelessWidget {
  const InterestingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Interesting For You"),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildArticleCard(
            context,
            title: "🌿 Secrets of Healthy Skin",
            imageUrl:
                "https://images.unsplash.com/photo-1589367923281-2157d50c0c84",
            content:
                "Your skin is your body’s largest organ — treat it with love! "
                "A balanced skincare routine with cleansing, hydration, and sun protection "
                "can keep your skin glowing naturally. Always remove makeup before sleeping "
                "and drink plenty of water daily.",
          ),
          _buildArticleCard(
            context,
            title: "☀ Morning Skincare Ritual",
            imageUrl:
                "https://images.unsplash.com/photo-1600180758890-6d02b8c6e2f5",
            content:
                "Start your day with a gentle cleanser to remove impurities. "
                "Apply a Vitamin C serum for brightening, followed by a moisturizer "
                "and a broad-spectrum SPF. Sunscreen is your best anti-aging tool — never skip it!",
          ),
          _buildArticleCard(
            context,
            title: "🌙 Night Time Rejuvenation",
            imageUrl:
                "https://images.unsplash.com/photo-1610993642262-1653e6ca4b91",
            content:
                "Nighttime is when your skin repairs itself. Use a mild face wash, "
                "follow it with toner, serum, and a nourishing night cream. "
                "Sleep for at least 7 hours to allow your skin to renew naturally.",
          ),
          _buildArticleCard(
            context,
            title: "🍎 Food for Glowing Skin",
            imageUrl:
                "https://images.unsplash.com/photo-1543353071-873f17a7a088",
            content:
                "You are what you eat! Include foods rich in antioxidants, "
                "like berries, nuts, leafy greens, and citrus fruits. "
                "Omega-3 fatty acids from fish and flaxseed promote elasticity and hydration.",
          ),
          _buildArticleCard(
            context,
            title: "💧 Importance of Hydration",
            imageUrl:
                "https://images.unsplash.com/photo-1600180758831-7e1b2a0b547c",
            content:
                "Water helps flush out toxins and maintain skin elasticity. "
                "Aim for at least 8 glasses daily. Herbal teas and water-rich foods "
                "like cucumber and watermelon are also great options.",
          ),
          _buildArticleCard(
            context,
            title: "🧴 Choosing the Right Products",
            imageUrl:
                "https://images.unsplash.com/photo-1600180758723-4e1b4b6b31e3",
            content:
                "Identify your skin type — oily, dry, combination, or sensitive. "
                "Choose products accordingly. Avoid harsh alcohol-based toners and focus "
                "on gentle, dermatologist-approved ingredients like ceramides and niacinamide.",
          ),
          _buildArticleCard(
            context,
            title: "🌼 Natural Remedies That Work",
            imageUrl:
                "https://images.unsplash.com/photo-1600180759007-b3f35b4a81b0",
            content:
                "Aloe vera, honey, and turmeric are natural healers for your skin. "
                "They reduce inflammation, fade scars, and improve radiance. "
                "Use them in moderation and patch-test before full application.",
          ),
          const SizedBox(height: 20),
          Center(
            child: ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content:
                        Text("✨ More interesting skincare articles coming soon!"),
                    backgroundColor: Colors.teal,
                  ),
                );
              },
              icon: const Icon(Icons.auto_stories_outlined),
              label: const Text("Load More Articles"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                padding:
                    const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildArticleCard(BuildContext context,
      {required String title,
      required String imageUrl,
      required String content}) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 20),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                imageUrl,
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
            const SizedBox(height: 8),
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