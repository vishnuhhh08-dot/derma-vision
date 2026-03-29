import 'package:flutter/material.dart';

class SkinCareTrackerPage extends StatefulWidget {
  const SkinCareTrackerPage({super.key});

  @override
  State<SkinCareTrackerPage> createState() => _SkinCareTrackerPageState();
}

class _SkinCareTrackerPageState extends State<SkinCareTrackerPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  // State Variables
  final Map<String, bool> _amRoutine = {"Cleanser": false, "Vitamin C": false, "SPF 50": false};
  final Map<String, bool> _pmRoutine = {"Double Cleanse": false, "Retinol": false, "Night Mask": false};
  int _waterGlasses = 0;
  String _selectedMood = "✨ Normal";

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  double get _overallProgress {
    int total = _amRoutine.length + _pmRoutine.length;
    int done = _amRoutine.values.where((e) => e).length + _pmRoutine.values.where((e) => e).length;
    return done / total;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const primaryColor = Color(0xFF6A85B1); // Soft Slate Blue
    const accentColor = Color(0xFFE91E63);

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text("Glow Journal", style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w800)),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.calendar_month_outlined, color: Colors.black54)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.settings_outlined, color: Colors.black54)),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            
            // --- Summary Header ---
            _buildSummaryCard(primaryColor),

            const SizedBox(height: 25),

            // --- Skin Mood Feature ---
            const Text("Skin Status", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _buildMoodSelector(),

            const SizedBox(height: 25),

            // --- Routine Tabs ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Routine", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Container(
                  decoration: BoxDecoration(color: Colors.grey.shade200, borderRadius: BorderRadius.circular(20)),
                  child: TabBar(
                    controller: _tabController,
                    isScrollable: true,
                    dividerColor: Colors.transparent,
                    indicator: BoxDecoration(color: primaryColor, borderRadius: BorderRadius.circular(20)),
                    labelColor: Colors.white,
                    unselectedLabelColor: Colors.black54,
                    tabs: const [Tab(text: "  AM  "), Tab(text: "  PM  ")],
                  ),
                ),
              ],
            ),
            
            SizedBox(
              height: 280,
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildChecklist(_amRoutine),
                  _buildChecklist(_pmRoutine),
                ],
              ),
            ),

            // --- Water Tracker (Modern UI) ---
            _buildWaterTracker(primaryColor),
            
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [color, color.withOpacity(0.8)]),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [BoxShadow(color: color.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Current Streak", style: TextStyle(color: Colors.white70, fontSize: 14)),
                  Text("12 Days 🔥", style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                ],
              ),
              CircularProgressIndicator(
                value: _overallProgress,
                backgroundColor: Colors.white24,
                color: Colors.white,
                strokeWidth: 6,
              )
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMoodSelector() {
    final moods = ["✨ Normal", "🌵 Dry", "💧 Oily", "🍎 Irritated"];
    return SizedBox(
      height: 45,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: moods.length,
        itemBuilder: (context, index) {
          bool isSelected = _selectedMood == moods[index];
          return GestureDetector(
            onTap: () => setState(() => _selectedMood = moods[index]),
            child: Container(
              margin: const EdgeInsets.only(right: 10),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? Colors.black87 : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: isSelected ? Colors.black87 : Colors.grey.shade300),
              ),
              child: Center(
                child: Text(moods[index], style: TextStyle(color: isSelected ? Colors.white : Colors.black87, fontWeight: FontWeight.w600)),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildChecklist(Map<String, bool> routine) {
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(vertical: 15),
      children: routine.keys.map((key) {
        return Container(
          margin: const EdgeInsets.only(bottom: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: Colors.grey.shade100),
          ),
          child: CheckboxListTile(
            title: Text(key, style: TextStyle(decoration: routine[key]! ? TextDecoration.lineThrough : null)),
            value: routine[key],
            activeColor: const Color(0xFF6A85B1),
            onChanged: (val) => setState(() => routine[key] = val!),
            controlAffinity: ListTileControlAffinity.leading,
          ),
        );
      }).toList(),
    );
  }

  Widget _buildWaterTracker(Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.blue.shade50, borderRadius: BorderRadius.circular(20)),
      child: Row(
        children: [
          const Icon(Icons.water_drop, color: Colors.blue, size: 30),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Hydration", style: TextStyle(fontWeight: FontWeight.bold)),
                Text("$_waterGlasses/8 glasses", style: TextStyle(color: Colors.blue.shade700)),
              ],
            ),
          ),
          IconButton(
            onPressed: () => setState(() => _waterGlasses > 0 ? _waterGlasses-- : null),
            icon: const Icon(Icons.remove_circle_outline),
          ),
          IconButton(
            onPressed: () => setState(() => _waterGlasses < 12 ? _waterGlasses++ : null),
            icon: const Icon(Icons.add_circle),
            color: Colors.blue,
          ),
        ],
      ),
    );
  }
}