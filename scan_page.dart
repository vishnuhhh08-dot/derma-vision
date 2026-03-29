import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;

class ScanPage extends StatefulWidget {
  const ScanPage({super.key});

  @override
  State<ScanPage> createState() => _ScanPageState();
}

class _ScanPageState extends State<ScanPage> {
  File? _image;
  String disease = "";
  String confidence = "";
  bool isLoading = false;

  final ImagePicker _picker = ImagePicker();

  Future<void> pickImageAndScan() async {
    final XFile? picked =
        await _picker.pickImage(source: ImageSource.gallery);

    if (picked == null) return;

    setState(() {
      _image = File(picked.path);
      isLoading = true;
      disease = "";
      confidence = "";
    });

    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse("http://127.0.0.1:5000/predict"),
      );

      request.files.add(
        await http.MultipartFile.fromPath('image', picked.path),
      );

      var response = await request.send();
      var responseData = await response.stream.bytesToString();
      var data = json.decode(responseData);

      setState(() {
        disease = data['disease'];
        confidence = data['confidence'].toString();
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
        disease = "Error occurred";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("AI Skin Scan"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _image != null
                ? Image.file(_image!, height: 250)
                : const Icon(Icons.image, size: 200, color: Colors.grey),

            const SizedBox(height: 20),

            ElevatedButton.icon(
              icon: const Icon(Icons.camera_alt),
              label: const Text("Select Image & Scan"),
              onPressed: pickImageAndScan,
            ),

            const SizedBox(height: 30),

            if (isLoading)
              const CircularProgressIndicator(),

            if (!isLoading && disease.isNotEmpty) ...[
              const Divider(),
              Text(
                "🦠 Disease: $disease",
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              Text(
                "📊 Confidence: $confidence %",
                style: const TextStyle(fontSize: 16),
              ),
            ]
          ],
        ),
      ),
    );
  }
}
