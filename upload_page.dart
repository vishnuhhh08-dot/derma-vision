import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:image/image.dart' as img;

class UploadPage extends StatefulWidget {
  const UploadPage({super.key});

  @override
  State<UploadPage> createState() => _UploadPageState();
}

class _UploadPageState extends State<UploadPage> {
  File? _image;
  String _predictedDisease = "";
  String _confidence = "";
  bool _showReport = false;
  bool _isAnalyzing = false;

  Interpreter? _interpreter;

  final TextEditingController _nameController = TextEditingController();

  final labels = [
  "Acne and Rosacea Photos",                                   // Index 0
  "Atopic Dermatitis Photos",                                  // Index 1
  "Bullous Disease Photos",                                     // Index 2
  "Eczema Photos",                                              // Index 3
  "Hair Loss Photos Alopecia and other Hair Diseases",          // Index 4
  "Lupus and other Connective Tissue diseases",                 // Index 5
  "Melanoma Skin Cancer Nevi and Moles",                        // Index 6
  "Psoriasis pictures Lichen Planus and related diseases",      // Index 7
  "Tinea Ringworm Candidiasis and other Fungal Infections",     // Index 8
  "Warts Molluscum and other Viral Infections"                  // Index 9
];


  @override
  void initState() {
    super.initState();
    _loadModel();
  }

  Future<void> _loadModel() async {
    try {
      _interpreter =
          await Interpreter.fromAsset('assets/images/skin_disease_model.tflite');
      debugPrint("Model Loaded Successfully");
    } catch (e) {
      debugPrint("Model load failed: $e");
    }
  }

  Future<List<List<List<double>>>> preprocessImage(
      File imageFile, int inputSize) async {
    final bytes = await imageFile.readAsBytes();
    img.Image? image = img.decodeImage(bytes);

    if (image == null) throw Exception("Image decode failed");

    image = img.copyResize(image, width: inputSize, height: inputSize);

    return List.generate(inputSize, (y) {
      return List.generate(inputSize, (x) {
        final p = image!.getPixel(x, y);
        return [
          p.r.toDouble(),
          p.g.toDouble(),
          p.b.toDouble(),
        ];
      });
    });
  }

  Future<void> runModel(File imageFile) async {
    if (_interpreter == null) return;

    setState(() {
      _isAnalyzing = true;
      _predictedDisease = "AI is Analyzing...";
      _showReport = false;
    });

    try {
      int modelInputSize = 224;
      final inputData = await preprocessImage(imageFile, modelInputSize);
      var input = [inputData];

      var output = List.generate(1, (_) => List.filled(10, 0.0));

      _interpreter!.run(input, output);

      final prediction = output[0];

      double maxVal = prediction[0];
      int maxIndex = 0;

      for (int i = 1; i < prediction.length; i++) {
        if (prediction[i] > maxVal) {
          maxVal = prediction[i];
          maxIndex = i;
        }
      }

      setState(() {
        _predictedDisease = labels[maxIndex];
        _confidence = (maxVal * 100).toStringAsFixed(2);
        _isAnalyzing = false;
      });
    } catch (e) {
      debugPrint("Prediction Error: $e");
      setState(() => _isAnalyzing = false);
    }
  }

  Future<void> _pickImage(ImageSource source) async {
    final picked = await ImagePicker().pickImage(source: source);
    if (picked == null) return;

    final imageFile = File(picked.path);

    setState(() {
      _image = imageFile;
      _predictedDisease = "";
      _confidence = "";
      _showReport = false;
    });

    await runModel(imageFile);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text(
          "Derma Vision AI",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF001A33),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            /// Patient Name Field
            TextField(
              controller: _nameController,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: "Enter Patient Name",
                labelStyle: const TextStyle(color: Colors.white70),
                filled: true,
                fillColor: Colors.white10,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// Image Box
            Container(
              height: 250,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white10,
                borderRadius: BorderRadius.circular(20),
              ),
              child: _image != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.file(_image!, fit: BoxFit.cover),
                    )
                  : const Center(
                      child: Text(
                        "Upload skin image",
                        style: TextStyle(color: Colors.white38),
                      ),
                    ),
            ),

            const SizedBox(height: 20),

            /// Camera & Gallery Buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _isAnalyzing
                        ? null
                        : () => _pickImage(ImageSource.camera),
                    icon: const Icon(Icons.camera_alt),
                    label: const Text("Camera"),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _isAnalyzing
                        ? null
                        : () => _pickImage(ImageSource.gallery),
                    icon: const Icon(Icons.photo_library),
                    label: const Text("Gallery"),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            /// Prediction Result
            if (_predictedDisease.isNotEmpty)
              Column(
                children: [

                  /// Result Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A1A1A),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color: Colors.greenAccent.withOpacity(0.3)),
                    ),
                    child: Column(
                      children: [
                        if (_isAnalyzing)
                          const CircularProgressIndicator(color: Colors.teal)
                        else ...[
                          const Text(
                            "ANALYSIS RESULT",
                            style: TextStyle(
                                color: Colors.grey, fontSize: 12),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            _predictedDisease,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.greenAccent,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Confidence: $_confidence%",
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// View Report Button
                  ElevatedButton.icon(
                    onPressed: () {
                      setState(() {
                        _showReport = !_showReport;
                      });
                    },
                    icon: const Icon(Icons.description),
                    label: const Text("View Report"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 30, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// Report UI
                  if (_showReport)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFF002B5B),
                            Color(0xFF001A33)
                          ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [

                          const Center(
                            child: Text(
                              "DERMA VISION MEDICAL REPORT",
                              style: TextStyle(
                                color: Colors.tealAccent,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          const Divider(
                              color: Colors.white24,
                              height: 30),

                          _buildReportRow(
                              "Patient Name",
                              _nameController.text),

                          const SizedBox(height: 15),

                          _buildReportRow(
                              "Detected Disease",
                              _predictedDisease),

                          const SizedBox(height: 15),

                          _buildReportRow(
                              "Confidence Level",
                              "$_confidence %"),

                          const SizedBox(height: 20),

                          const Text(
                            "Note: This AI result is for preliminary screening only. Please consult a dermatologist.",
                            style: TextStyle(
                                color: Colors.white60,
                                fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildReportRow(String title, String value) {
    return Row(
      mainAxisAlignment:
          MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
              color: Colors.white70,
              fontWeight: FontWeight.w500),
        ),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.right,
            style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}
