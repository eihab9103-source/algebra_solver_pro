import 'dart:math';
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
class TopicsScreen extends StatelessWidget {
  final GradeInfo grade;
  const TopicsScreen({super.key, required this.grade});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(grade.title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)), backgroundColor: grade.color, iconTheme: const IconThemeData(color: Colors.white)),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: grade.topics.length,
        itemBuilder: (context, index) {
          final topic = grade.topics[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: Icon(Icons.functions, color: grade.color, size: 30),
              title: Text(topic.title, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(topic.formulaHint),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => SolverScreen(topic: topic, themeColor: grade.color))),
            ),
          );
        },
      ),
    );
  }
}

class SolverScreen extends StatefulWidget {
  final TopicInfo topic;
  final Color themeColor;
  const SolverScreen({super.key, required this.topic, required this.themeColor});
  @override
  State<SolverScreen> createState() => _SolverScreenState();
}

class _SolverScreenState extends State<SolverScreen> {
  late List<TextEditingController> controllers;
  String finalResult = '', detailedSteps = '';
  bool showSteps = false;

  @override
  void initState() {
    super.initState();
    controllers = List.generate(widget.topic.inputLabels.length, (_) => TextEditingController());
  }

  double fact(int n) {
    double r = 1;
    for (int i = 2; i <= n; i++) r *= i;
    return r;
  }

  void calculate() {
    setState(() {
      showSteps = false;
      try {
        final v = controllers.map((c) => double.parse(c.text.trim())).toList();
        switch (widget.topic.id) {
          case 'prep1_linear':
            double x = (v[2] - v[1]) / v[0];
            finalResult = 'قيمة س = ${x.toStringAsFixed(2)}';
            detailedSteps = '1. ننقل الحد المطلق (${v[1]}) بعكس الإشارة: ${v[0]} س = ${v[2] - v[1]}\n2. نقسم على معامل س (${v[0]}): س = ${x.toStringAsFixed(2)}';
            break;
          case 'prep1_power':
            num res = pow(v[0], v[1]);
            finalResult = 'الناتج = $res';
            detailedSteps = 'نضرب الأساس (${v[0]}) في نفسه (${v[1]}) من المرات = $res';
            break;
          case 'prep2_factor':
            double d = v[0] * v[0] - 4 * v[1];
            if (d < 0) { finalResult = 'غير قابل للتحليل في ح'; detailedSteps = 'المميز = $d (سالب).'; }
            else {
              double r1 = (-v[0] + sqrt(d)) / 2, r2 = (-v[0] - sqrt(d)) / 2;
              finalResult = 'الجذران: س = $r1 ، س = $r2';
              detailedSteps = '1. نبحث عن عددين حاصل ضربهما ${v[1]} ومجموعهما ${v[0]}.\n2. القوسان: (س - ($r1)) (س - ($r2))';
            }
            break;
          case 'prep2_roots':
            String sq = v[0] >= 0 ? sqrt(v[0]).toStringAsFixed(3) : 'غير معرف';
            double cb = v[0] >= 0 ? pow(v[0], 1 / 3).toDouble() : -pow(-v[0], 1 / 3).toDouble();
            finalResult = 'التربيعي: $sq | التكعيبي: ${cb.toStringAsFixed(3)}';
            detailedSteps = 'الجذر التربيعي = $sq ، والجذر التكعيبي = ${cb.toStringAsFixed(3)}';
            break;
          case 'prep3_quadratic':
            double d = v[1] * v[1] - 4 * v[0] * v[2];
            if (d < 0) { finalResult = 'مجموعة الحل = فاي (Ø)'; detailedSteps = 'المميز (ب² - 4أجـ) = $d (سالب).'; }
            else {
              double x1 = (-v[1] + sqrt(d)) / (2 * v[0]), x2 = (-v[1] - sqrt(d)) / (2 * v[0]);
              finalResult = 'س1 = ${x1.toStringAsFixed(2)} ، س2 = ${x2.toStringAsFixed(2)}';
              detailedSteps = '1. المميز = $d\n2. بالقانون العام: س = (-ب ± √المميز) ÷ 2أ\n3. الحلول: ${x1.toStringAsFixed(2)} و ${x2.toStringAsFixed(2)}';
            }
            break;
          case 'prep3_two_vars':
            double det = v[0] * v[4] - v[3] * v[1];
            if (det == 0) { finalResult = 'لا يوجد حل وحيد'; detailedSteps = 'محدد المعاملات يساوي صفراً.'; }
            else {
              double x = (v[2] * v[4] - v[5] * v[1]) / det, y = (v[0] * v[5] - v[3] * v[2]) / det;
              finalResult = 'س = ${x.toStringAsFixed(2)} ، ص = ${y.toStringAsFixed(2)}';
              detailedSteps = '1. محدد المعاملات Δ = $det\n2. س = Δس ÷ Δ = ${x.toStringAsFixed(2)}\n3. ص = Δص ÷ Δ = ${y.toStringAsFixed(2)}';
            }
            break;
          case 'sec1_det2':
            double res = (v[0] * v[3]) - (v[1] * v[2]);
            finalResult = 'قيمة المحدد = $res';
            detailedSteps = '(القطر الرئيسي ${v[0]}×${v[3]}) - (القطر الآخر ${v[1]}×${v[2]}) = $res';
            break;
          case 'sec1_complex':
            int rem = v[0].toInt() % 4; if (rem < 0) rem += 4;
            String ans = ['1', 'ت', '-1', '-ت'][rem];
            finalResult = 'ت^${v[0].toInt()} = $ans';
            detailedSteps = 'باقي قسمة الأس (${v[0].toInt()}) على 4 هو $rem، إذن الناتج = $ans';
            break;
          case 'sec2_arith_seq':
            int n = v[2].toInt();
            double tn = v[0] + (n - 1) * v[1], sn = (n / 2) * (2 * v[0] + (n - 1) * v[1]);
            finalResult = 'الحد النوني = $tn | المجموع = $sn';
            detailedSteps = '1. ح_$n = أ + (ن-1)د = $tn\n2. جـ_$n = (ن/2)[2أ + (ن-1)د] = $sn';
            break;
          case 'sec2_log':
            double res = log(v[0]) / log(v[1]);
            finalResult = 'الناتج = ${res.toStringAsFixed(4)}';
            detailedSteps = 'لو(${v[0]}) ÷ لو(${v[1]}) = ${res.toStringAsFixed(4)}';
            break;
          case 'sec3_perm_comb':
            int n = v[0].toInt(), r = v[1].toInt();
            double nPr = fact(n) / fact(n - r), nCr = nPr / fact(r);
            finalResult = 'التباديل = ${nPr.toInt()} | التوافيق = ${nCr.toInt()}';
            detailedSteps = '1. التباديل = $n! ÷ ${n - r}! = ${nPr.toInt()}\n2. التوافيق = ${nPr.toInt()} ÷ $r! = ${nCr.toInt()}';
            break;
          case 'sec3_binomial':
            int n = v[0].toInt(), r = v[1].toInt() - 1;
            double nCr = fact(n) / (fact(r) * fact(n - r));
            finalResult = 'ح_${r + 1} = ${nCr.toInt()} س^${n - r} أ^$r';
            detailedSteps = 'رتبة الحد = ر+1 ← ر = $r\nالمعامل = ${n}ق${r} = ${nCr.toInt()}';
            break;
        }
      } catch (e) {
        finalResult = 'يرجى إدخال أرقام صحيحة في جميع الخانات';
        detailedSteps = 'تأكد من ملء جميع الحقول بأرقام صالحة.';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.topic.title, style: const TextStyle(color: Colors.white, fontSize: 15)), backgroundColor: widget.themeColor, iconTheme: const IconThemeData(color: Colors.white)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(widget.topic.formulaHint, style: TextStyle(fontWeight: FontWeight.bold, color: widget.themeColor), textAlign: TextAlign.center),
            const SizedBox(height: 14),
            ...List.generate(widget.topic.inputLabels.length, (i) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: TextField(controller: controllers[i], keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true), decoration: InputDecoration(labelText: widget.topic.inputLabels[i], border: const OutlineInputBorder())),
            )),
            ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: widget.themeColor, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 14)), onPressed: calculate, child: const Text('احسب الناتج الآن', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold))),
            if (finalResult.isNotEmpty) ...[
              const SizedBox(height: 16),
              Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: Colors.green.shade50, borderRadius: BorderRadius.circular(10), border: Border.all(color: Colors.green)), child: Text(finalResult, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold), textAlign: TextAlign.center)),
              const SizedBox(height: 10),
              OutlinedButton.icon(onPressed: () => setState(() => showSteps = !showSteps), icon: const Icon(Icons.menu_book), label: Text(showSteps ? 'إخفاء خطوات الحل' : 'شرح خطوات الحل بالتفصيل')),
              if (showSteps) Container(margin: const EdgeInsets.only(top: 10), padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: Colors.amber.shade50, borderRadius: BorderRadius.circular(10)), child: Text(detailedSteps, style: const TextStyle(fontSize: 15, height: 1.6))),
            ],
          ],
        ),
      ),
    );
  }
}
