import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String name = "";
  String email = "";

  String? gender;       // 🔹 nullable
  DateTime? dob;        // 🔹 nullable

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  Future<void> loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      name = prefs.getString('user_name') ?? "Your Name";
      email = prefs.getString('user_email') ?? "Not logged in";
      gender = prefs.getString('gender');
      final dobString = prefs.getString('dob');
      if (dobString != null) {
        dob = DateTime.parse(dobString);
      }
    });
  }

  Future<void> saveGender(String value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('gender', value);
    setState(() => gender = value);
  }

  Future<void> saveDob(DateTime value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('dob', value.toIso8601String());
    setState(() => dob = value);
  }

  int calculateAge(DateTime dob) {
    final today = DateTime.now();
    int age = today.year - dob.year;
    if (today.month < dob.month ||
        (today.month == dob.month && today.day < dob.day)) {
      age--;
    }
    return age;
  }

  @override
  Widget build(BuildContext context) {
    final age = dob == null ? null : calculateAge(dob!);

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F8),
      appBar: AppBar(
        title: const Text('My Profile'),
        centerTitle: true,
        backgroundColor: const Color(0xFF1976D2),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage('assets/profile_placeholder.png'),
            ),
            const SizedBox(height: 15),

            Text(
              name,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text(email, style: const TextStyle(color: Colors.grey)),

            const SizedBox(height: 25),

            // 🔹 GENDER
            _buildInfoCard(
              title: "Gender",
              value: gender ?? "Not added",
              onAdd: showGenderDialog,
            ),

            const SizedBox(height: 10),

            // 🔹 DOB
            _buildInfoCard(
              title: "Date of Birth",
              value: dob == null
                  ? "Not added"
                  : "${dob!.day}/${dob!.month}/${dob!.year}",
              onAdd: pickDob,
            ),

            const SizedBox(height: 10),

            // 🔹 AGE
            _buildInfoCard(
              title: "Age",
              value: age == null ? "Not added" : "$age years",
              onAdd: pickDob,
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 GENDER DIALOG
  void showGenderDialog() {
    String tempGender = gender ?? "Male";

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Select Gender"),
        content: DropdownButton<String>(
          value: tempGender,
          items: ["Male", "Female", "Other"]
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: (val) {
            tempGender = val!;
          },
        ),
        actions: [
          TextButton(
            onPressed: () {
              saveGender(tempGender);
              Navigator.pop(context);
            },
            child: const Text("SAVE"),
          ),
        ],
      ),
    );
  }

  // 🔹 DOB PICKER
  Future<void> pickDob() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: dob ?? DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      saveDob(picked);
    }
  }

  Widget _buildInfoCard({
    required String title,
    required String value,
    required VoidCallback onAdd,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style:
                  const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
          Row(
            children: [
              Text(value,
                  style: const TextStyle(color: Colors.grey, fontSize: 14)),
              const SizedBox(width: 8),
              IconButton(
                icon: const Icon(Icons.add, color: Color(0xFF1976D2)),
                onPressed: onAdd,
              )
            ],
          ),
        ],
      ),
    );
  }
}
