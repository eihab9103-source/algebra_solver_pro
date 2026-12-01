import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'grades_data.dart';

const String defaultGeminiApiKey = 'YOUR_GEMINI_API_KEY_HERE';

void main() => runApp(const AlgebraApp());

class AlgebraApp extends StatelessWidget {
  const AlgebraApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'حاسبة الجبر الذكية AI',
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar', 'EG'),
      supportedLocales: const [Locale('ar', 'EG')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(primarySwatch: Colors.indigo, useMaterial3: true, fontFamily: 'Arial'),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('حاسبة الجبر الذكية AI', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.indigo.shade900,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            InkWell(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AiCameraSolverScreen())),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [Colors.deepPurple.shade800, Colors.indigo.shade700]),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Row(
                  children: [
                    CircleAvatar(radius: 25, backgroundColor: Colors.white24, child: Icon(Icons.camera_alt, color: Colors.amberAccent, size: 28)),
                    SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('حل المسائل بالكاميرا والذكاء الاصطناعي', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                          SizedBox(height: 4),
                          Text('صوّر أي مسألة خارجية ليحلها AI ويشرح خطواتها', style: TextStyle(fontSize: 12, color: Colors.white70)),
                        ],
                      ),
                    ),
                    Icon(Icons.auto_awesome, color: Colors.amberAccent),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            Expanded(
              child: ListView.separated(
                itemCount: allGrades.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final grade = allGrades[index];
                  return ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: grade.color,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 18),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TopicsScreen(grade: grade))),
                    child: Row(
                      children: [
                        CircleAvatar(backgroundColor: Colors.white24, child: Text('${index + 1}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(grade.title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                              Text(grade.subtitle, style: const TextStyle(fontSize: 12, color: Colors.white70)),
                            ],
                          ),
                        ),
                        const Icon(Icons.arrow_forward_ios, size: 16),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class AiCameraSolverScreen extends StatefulWidget {
  const AiCameraSolverScreen({super.key});
  @override
  State<AiCameraSolverScreen> createState() => _AiCameraSolverScreenState();
}

class _AiCameraSolverScreenState extends State<AiCameraSolverScreen> {
  final _questionController = TextEditingController();
  final _apiKeyController = TextEditingController(text: defaultGeminiApiKey == 'YOUR_GEMINI_API_KEY_HERE' ? '' : defaultGeminiApiKey);
  File? _selectedImage;
  String _aiResponse = '';
  bool _isLoading = false;

  Future<void> _pickImage(ImageSource source) async {
    final picked = await ImagePicker().pickImage(source: source, imageQuality: 85);
    if (picked != null) setState(() { _selectedImage = File(picked.path); _aiResponse = ''; });
  }

  Future<void> _solveWithAi() async {
    final apiKey = _apiKeyController.text.trim();
    if (apiKey.isEmpty) { setState(() => _aiResponse = '⚠️ يرجى إدخال مفتاح Gemini API أولاً.'); return; }
    if (_selectedImage == null && _questionController.text.trim().isEmpty) { setState(() => _aiResponse = '⚠️ يرجى تصوير المسألة أو كتابتها.'); return; }
    setState(() { _isLoading = true; _aiResponse = ''; });
    try {
      final url = Uri.parse('https://googleapis.com');
      const prompt = 'أنت مدرس رياضيات خبير في الجبر. اقرأ المسألة المرفقة وأعطِ الناتج النهائي ثم شرح خطوات الحل بالتفصيل باللغة العربية.';
      final List<Map<String, dynamic>> parts = [{'text': '$prompt\n${_questionController.text}'}];
      if (_selectedImage != null) {
        final bytes = await _selectedImage!.readAsBytes();
        parts.add({'inline_data': {'mime_type': 'image/jpeg', 'data': base64Encode(bytes)}});
      }
      final res = await http.post(url, headers: {'Content-Type': 'application/json'}, body: jsonEncode({'contents': [{'parts': parts}]}));
      final data = jsonDecode(res.body);
      if (res.statusCode == 200) {
        setState(() => _aiResponse = data['candidates'][0]['content']['parts'][0]['text'] ?? 'تم الحل.');
      } else {
        setState(() => _aiResponse = '❌ خطأ من الخادم: ${data['error']?['message'] ?? res.body}');
      }
    } catch (e) {
      setState(() => _aiResponse = '❌ خطأ في الاتصال: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('حل المسائل بالذكاء الاصطناعي', style: TextStyle(color: Colors.white, fontSize: 16)), backgroundColor: Colors.deepPurple.shade800, iconTheme: const IconThemeData(color: Colors.white)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(controller: _apiKeyController, decoration: const InputDecoration(labelText: 'مفتاح Gemini API المجاني', border: OutlineInputBorder())),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: ElevatedButton.icon(onPressed: () => _pickImage(ImageSource.camera), icon: const Icon(Icons.camera_alt), label: const Text('تصوير المسألة'))),
                const SizedBox(width: 10),
                Expanded(child: OutlinedButton.icon(onPressed: () => _pickImage(ImageSource.gallery), icon: const Icon(Icons.photo), label: const Text('من المعرض'))),
              ],
            ),
            if (_selectedImage != null) Padding(padding: const EdgeInsets.symmetric(vertical: 10), child: Image.file(_selectedImage!, height: 200, fit: BoxFit.cover)),
            const SizedBox(height: 10),
            TextField(controller: _questionController, maxLines: 2, decoration: const InputDecoration(labelText: 'أو اكتب المسألة نصياً هنا', border: OutlineInputBorder())),
            const SizedBox(height: 14),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.amber.shade800, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 14)),
              onPressed: _isLoading ? null : _solveWithAi,
              icon: const Icon(Icons.auto_awesome),
              label: Text(_isLoading ? 'جاري الحل...' : 'حل المسألة واشرح الخطوات'),
            ),
            if (_aiResponse.isNotEmpty) Container(margin: const EdgeInsets.only(top: 16), padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: Colors.deepPurple.shade50, borderRadius: BorderRadius.circular(12)), child: SelectableText(_aiResponse, style: const TextStyle(fontSize: 15, height: 1.6))),
          ],
        ),
      ),
    );
  }
}
class AiCameraSolverScreen extends StatefulWidget {
  const AiCameraSolverScreen({super.key});
  @override
  State<AiCameraSolverScreen> createState() => _AiCameraSolverScreenState();
}

class _AiCameraSolverScreenState extends State<AiCameraSolverScreen> {
  final _questionController = TextEditingController();
  final _apiKeyController = TextEditingController(text: defaultGeminiApiKey == 'YOUR_GEMINI_API_KEY_HERE' ? '' : defaultGeminiApiKey);
  File? _selectedImage;
  String _aiResponse = '';
  bool _isLoading = false;

  Future<void> _pickImage(ImageSource source) async {
    final picked = await ImagePicker().pickImage(source: source, imageQuality: 85);
    if (picked != null) setState(() { _selectedImage = File(picked.path); _aiResponse = ''; });
  }

  Future<void> _solveWithAi() async {
    final apiKey = _apiKeyController.text.trim();
    if (apiKey.isEmpty) { setState(() => _aiResponse = '⚠️ يرجى إدخال مفتاح Gemini API أولاً.'); return; }
    if (_selectedImage == null && _questionController.text.trim().isEmpty) { setState(() => _aiResponse = '⚠️ يرجى تصوير المسألة أو كتابتها.'); return; }
    setState(() { _isLoading = true; _aiResponse = ''; });
    try {
      final url = Uri.parse('https://googleapis.com');
      const prompt = 'أنت مدرس رياضيات خبير في الجبر. اقرأ المسألة المرفقة وأعطِ الناتج النهائي ثم شرح خطوات الحل بالتفصيل باللغة العربية.';
      final List<Map<String, dynamic>> parts = [{'text': '$prompt\n${_questionController.text}'}];
      if (_selectedImage != null) {
        final bytes = await _selectedImage!.readAsBytes();
        parts.add({'inline_data': {'mime_type': 'image/jpeg', 'data': base64Encode(bytes)}});
      }
      final res = await http.post(url, headers: {'Content-Type': 'application/json'}, body: jsonEncode({'contents': [{'parts': parts}]}));
      final data = jsonDecode(res.body);
      if (res.statusCode == 200) {
        setState(() => _aiResponse = data['candidates'][0]['content']['parts'][0]['text'] ?? 'تم الحل.');
      } else {
        setState(() => _aiResponse = '❌ خطأ من الخادم: ${data['error']?['message'] ?? res.body}');
      }
    } catch (e) {
      setState(() => _aiResponse = '❌ خطأ في الاتصال: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('حل المسائل بالذكاء الاصطناعي', style: TextStyle(color: Colors.white, fontSize: 16)), backgroundColor: Colors.deepPurple.shade800, iconTheme: const IconThemeData(color: Colors.white)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(controller: _apiKeyController, decoration: const InputDecoration(labelText: 'مفتاح Gemini API المجاني', border: OutlineInputBorder())),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: ElevatedButton.icon(onPressed: () => _pickImage(ImageSource.camera), icon: const Icon(Icons.camera_alt), label: const Text('تصوير المسألة'))),
                const SizedBox(width: 10),
                Expanded(child: OutlinedButton.icon(onPressed: () => _pickImage(ImageSource.gallery), icon: const Icon(Icons.photo), label: const Text('من المعرض'))),
              ],
            ),
            if (_selectedImage != null) Padding(padding: const EdgeInsets.symmetric(vertical: 10), child: Image.file(_selectedImage!, height: 200, fit: BoxFit.cover)),
            const SizedBox(height: 10),
            TextField(controller: _questionController, maxLines: 2, decoration: const InputDecoration(labelText: 'أو اكتب المسألة نصياً هنا', border: OutlineInputBorder())),
            const SizedBox(height: 14),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.amber.shade800, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 14)),
              onPressed: _isLoading ? null : _solveWithAi,
              icon: const Icon(Icons.auto_awesome),
              label: Text(_isLoading ? 'جاري الحل...' : 'حل المسألة واشرح الخطوات'),
            ),
            if (_aiResponse.isNotEmpty) Container(margin: const EdgeInsets.only(top: 16), padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: Colors.deepPurple.shade50, borderRadius: BorderRadius.circular(12)), child: SelectableText(_aiResponse, style: const TextStyle(fontSize: 15, height: 1.6))),
          ],
        ),
      ),
    );
  }
}
