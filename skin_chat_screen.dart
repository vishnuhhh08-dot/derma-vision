import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

class SkinChatScreen extends StatefulWidget {
  const SkinChatScreen({super.key});

  @override
  State<SkinChatScreen> createState() => _SkinChatScreenState();
}

class _SkinChatScreenState extends State<SkinChatScreen> with SingleTickerProviderStateMixin {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, String>> _messages = [];
  bool _isLoading = false;
  
  // Snowflakes க்கான லிஸ்ட்
  List<Snowflake> _snowflakes = List.generate(50, (index) => Snowflake());
  late AnimationController _snowController;

  static const String _apiKey = 'AIzaSyD2aZSiEfvTffEytdgLZoTvVM2SuBiwwPA'; 
  late final GenerativeModel _model;

  @override
  void initState() {
    super.initState();
    _model = GenerativeModel(
      model: 'gemini-2.5-flash', 
      apiKey: _apiKey,
    );

    // பனிப்பொழிவு அனிமேஷன் கண்ட்ரோலர்
    _snowController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..addListener(() {
        setState(() {
          for (var snowflake in _snowflakes) {
            snowflake.fall();
          }
        });
      })..repeat();
  }

  @override
  void dispose() {
    _snowController.dispose();
    super.dispose();
  }

  Future<void> _sendMessage() async {
    final prompt = _controller.text.trim();
    if (prompt.isEmpty) return;
    setState(() {
      _messages.add({"role": "user", "text": prompt});
      _isLoading = true;
    });
    _controller.clear();
    try {
      final content = [Content.text(prompt)];
      final response = await _model.generateContent(content);
      setState(() {
        _messages.add({"role": "bot", "text": response.text ?? "Sorry, I couldn't understand."});
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _messages.add({"role": "bot", "text": "Error: $e"});
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Derma Scan AI Assistant", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF001A33),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      // Stack பயன்படுத்தி பின்னணியில் பனிப்பொழிவை வைக்கிறோம்
      body: Stack(
        children: [
          // ❄️ பனிப்பொழிவு லேயர்
          CustomPaint(
            painter: SnowPainter(_snowflakes),
            size: Size.infinite,
          ),
          
          // 💬 சாட் லேயர்
          Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: _messages.length,
                  itemBuilder: (context, index) {
                    final msg = _messages[index];
                    bool isUser = msg['role'] == 'user';
                    return ListTile(
                      title: Align(
                        alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                          decoration: BoxDecoration(
                            color: isUser ? const Color(0xFF004080).withOpacity(0.8) : const Color(0xFF262626).withOpacity(0.8),
                            borderRadius: BorderRadius.circular(15),
                            border: Border.all(color: Colors.white10), // லேசான பார்டர்
                          ),
                          child: Text(msg['text']!, style: const TextStyle(color: Colors.white)),
                        ),
                      ),
                    );
                  },
                ),
              ),
              if (_isLoading) const LinearProgressIndicator(backgroundColor: Colors.transparent),
              
              // Input Area
              Container(
                padding: const EdgeInsets.all(8.0),
                color: Colors.black.withOpacity(0.5),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: "Ask about skin health...",
                          hintStyle: const TextStyle(color: Colors.grey),
                          filled: true,
                          fillColor: const Color(0xFF333333),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(25), borderSide: BorderSide.none),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    CircleAvatar(
                      backgroundColor: const Color(0xFF004080),
                      child: IconButton(icon: const Icon(Icons.send, color: Colors.white), onPressed: _sendMessage),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ❄️ பனித்துளி தர்க்கம் (Logic)
class Snowflake {
  double x = Random().nextDouble() * 400; // Screen width-க்கு ஏற்ப மாறும்
  double y = Random().nextDouble() * 800;
  double radius = Random().nextDouble() * 2 + 1;
  double velocity = Random().nextDouble() * 2 + 1;

  void fall() {
    y += velocity;
    if (y > 800) { // ஸ்கிரீன் கீழே சென்றால் மீண்டும் மேலே வர
      y = 0;
      x = Random().nextDouble() * 400;
    }
  }
}

// ❄️ பனித்துளி வரையும் முறை (Painter)
class SnowPainter extends CustomPainter {
  final List<Snowflake> snowflakes;
  SnowPainter(this.snowflakes);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white.withOpacity(0.7)..style = PaintingStyle.fill;
    for (var snowflake in snowflakes) {
      canvas.drawCircle(Offset(snowflake.x % size.width, snowflake.y % size.height), snowflake.radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}