import 'package:flutter/material.dart';

// Unga Pages
import 'refer_doctor_page.dart';
import 'skin_health_page.dart';
import 'skin_analysis_page.dart';
import 'latest_report_page.dart';
import 'interesting_page.dart';
import 'skin_chat_screen.dart';
import 'upload_page.dart'; // ✅ Import UploadPage
import 'skin_care_tracker_page.dart';
import 'search_ointment_page.dart';
import 'video_call_screen.dart';



class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;
  int _currentPage = 0;
  final PageController _pageController = PageController();

  final List<Map<String, dynamic>> _bottomItems = [
    {'icon': Icons.dashboard, 'label': 'Home'},
    {'icon': Icons.help_outline, 'label': 'Help'},
    {'icon': Icons.info_outline, 'label': 'About'},
    {'icon': Icons.settings, 'label': 'Settings'},
  ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
    if (index == 1) Navigator.pushNamed(context, '/help');
    if (index == 2) Navigator.pushNamed(context, '/about');
    if (index == 3) Navigator.pushNamed(context, '/settings');
  }

  @override
  Widget build(BuildContext context) {
    const primaryColor = Color(0xFF4A90E2);
    const accentColor = Color(0xFF5E35B1);
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 🔷 TOP SECTION (Gradient Header)
            Container(
              height: height * 0.45,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF4A90E2), Color(0xFF1565C0)],
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(35),
                  bottomRight: Radius.circular(35),
                ),
              ),
              padding: const EdgeInsets.fromLTRB(24, 60, 24, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Derma Vision",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: PageView(
                      controller: _pageController,
                      onPageChanged: (i) => setState(() => _currentPage = i),
                      children: [
                        _buildFeatureCard(
                          imagePath: "assets/images/ai_scan.jpg",
                          title: "AI Skin Scan",
                          description: "Capture your skin using camera",
                          textColor: primaryColor,
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const UploadPage()),
                            );
                          },
                        ),
                        _buildFeatureCard(
                          imagePath: "assets/images/analysis.jpg",
                          title: "Upload Image",
                          description: "Select image from gallery",
                          textColor: accentColor,
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const UploadPage()),
                            );
                          },
                        ),
                        _buildFeatureCard(
                          imagePath: "assets/images/refer_doctor.jpg",
                          title: "Refer Doctor",
                          description: "Consult dermatologists",
                          textColor: Colors.green,
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const ReferDoctorPage()),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // 🔷 VERTICAL OPTIONS (Including Chatbot)
            _buildVerticalCard(
              title: "Skin Health",
              desc: "Daily skin care tips and health info",
              color: primaryColor,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SkinHealthPage()),
              ),
            ),
            _buildVerticalCard(
              title: "Skin Analysis",
              desc: "Analyze your skin image using AI",
              color: accentColor,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SkinAnalysisPage()),
              ),
            ),
            _buildVerticalCard(
              title: "Latest Report",
              desc: "View your recent diagnosis reports",
              color: Colors.deepOrange,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const LatestReportPage()),
              ),
            ),
            _buildVerticalCard(
              title: "Interesting Facts",
              desc: "Learn interesting skin facts",
              color: Colors.teal,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const InterestingPage()),
              ),
            ),
            _buildVerticalCard(
              title: "Ask AI Assistant",
              desc: "Chat with our AI about skin concerns",
              color: Colors.indigo,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SkinChatScreen()),
              ),
            ),
            _buildVerticalCard(
  title: "Skin Care Routine",
  desc: "Track daily skin care steps",
  color: Colors.pinkAccent,
  onTap: () => Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => const SkinCareTrackerPage()),
  ),
),
_buildVerticalCard(
  title: "Search Ointments",
  desc: "Find ointments for skin diseases",
  color: Colors.green,
  onTap: () => Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => const SearchOintmentPage()),
  ),
),
_buildVerticalCard(
  title: "Live Consultation",
  desc: "Start live video call with dermatologist",
  color: Colors.redAccent,
  onTap: () => Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => const VideoCallScreen(channelName: "dermaCall"),
    ),
  ),
),



            const SizedBox(height: 30),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: primaryColor,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: _bottomItems
            .map((e) => BottomNavigationBarItem(icon: Icon(e['icon']), label: e['label']))
            .toList(),
      ),
    );
  }

  // UI Component: Horizontal Feature Cards
  Widget _buildFeatureCard({
    required String imagePath,
    required String title,
    required String description,
    required Color textColor,
    required VoidCallback onPressed,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        color: Colors.white,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Stack(
          children: [
            Positioned.fill(child: Image.asset(imagePath, fit: BoxFit.cover)),
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.black54, Colors.transparent],
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                ),
              ),
            ),
            Positioned(
              left: 16, right: 16, bottom: 15,
              child: Column(
                children: [
                  Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 4),
                  Text(description, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12, color: Colors.white70)),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: onPressed,
                    style: ElevatedButton.styleFrom(backgroundColor: textColor, foregroundColor: Colors.white),
                    child: const Text("Explore"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // UI Component: Vertical Action Cards
  Widget _buildVerticalCard({
    required String title,
    required String desc,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(colors: [color.withOpacity(0.8), color]),
          boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                  const SizedBox(height: 4),
                  Text(desc, style: const TextStyle(color: Colors.white70, fontSize: 13)),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 18),
          ],
        ),
      ),
    );
  }
}
