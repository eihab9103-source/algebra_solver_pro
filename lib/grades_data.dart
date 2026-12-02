import 'dart:math';
import 'package:flutter/material.dart';

class GradeInfo {
  final String title, subtitle;
  final Color color;
  final List<TopicInfo> topics;
  GradeInfo({required this.title, required this.subtitle, required this.color, required this.topics});
}

class TopicInfo {
  final String id, title, formulaHint;
  final List<String> inputLabels;
  TopicInfo({required this.id, required this.title, required this.formulaHint, required this.inputLabels});
}

final List<GradeInfo> allGrades = [
  GradeInfo(
    title: 'الصف الأول الإعدادي',
    subtitle: 'معادلات الدرجة الأولى والأسس',
    color: Colors.blue.shade700,
    topics: [
      TopicInfo(id: 'prep1_linear', title: 'معادلة الدرجة الأولى (أ س + ب = جـ)', formulaHint: 'أدخل معامل س (أ)، والحد المطلق (ب)، والناتج (جـ)', inputLabels: ['معامل س (أ)', 'الحد المطلق (ب)', 'الناتج (جـ)']),
      TopicInfo(id: 'prep1_power', title: 'حساب القوى والأسس (أ^ن)', formulaHint: 'أدخل الأساس (أ) والأس (ن)', inputLabels: ['الأساس (أ)', 'الأس (ن)']),
    ],
  ),
  GradeInfo(
    title: 'الصف الثاني الإعدادي',
    subtitle: 'تحليل المقدار الثلاثي والجذور',
    color: Colors.teal.shade700,
    topics: [
      TopicInfo(id: 'prep2_factor', title: 'تحليل المقدار الثلاثي (س² + ب س + جـ)', formulaHint: 'أدخل معامل س (ب) والحد المطلق (جـ)', inputLabels: ['معامل س (ب)', 'الحد المطلق (جـ)']),
      TopicInfo(id: 'prep2_roots', title: 'الجذر التربيعي والتكعيبي لعدد', formulaHint: 'أدخل العدد المطلوب حساب جذوره', inputLabels: ['العدد (س)']),
    ],
  ),
  GradeInfo(
    title: 'الصف الثالث الإعدادي',
    subtitle: 'المعادلات الآنية والقانون العام',
    color: Colors.green.shade700,
    topics: [
      TopicInfo(id: 'prep3_quadratic', title: 'حل معادلة الدرجة الثانية بالقانون العام', formulaHint: 'الصورة العامة: أ س² + ب س + جـ = 0', inputLabels: ['معامل س² (أ)', 'معامل س (ب)', 'الحد المطلق (جـ)']),
      TopicInfo(id: 'prep3_two_vars', title: 'حل معادلتين في متغيرين (أ1 س + ب1 ص = جـ1)', formulaHint: 'أدخل معاملات المعادلة الأولى ثم الثانية', inputLabels: ['أ1', 'ب1', 'جـ1', 'أ2', 'ب2', 'جـ2']),
    ],
  ),
  GradeInfo(
    title: 'الصف الأول الثانوي',
    subtitle: 'الأعداد المركبة والمحددات',
    color: Colors.orange.shade800,
    topics: [
      TopicInfo(id: 'sec1_det2', title: 'فك المحدد الثنائي (2 × 2)', formulaHint: 'الصف الأول (أ، ب) والصف الثاني (جـ، د)', inputLabels: ['أ (صف1 عمود1)', 'ب (صف1 عمود2)', 'جـ (صف2 عمود1)', 'د (صف2 عمود2)']),
      TopicInfo(id: 'sec1_complex', title: 'تبسيط قوى العدد التخيلي (ت^ن)', formulaHint: 'أدخل الأس الصحيح (ن) للعدد التخيلي ت', inputLabels: ['الأس (ن)']),
    ],
  ),
  GradeInfo(
    title: 'الصف الثاني الثانوي',
    subtitle: 'المتتابعات واللوغاريتمات',
    color: Colors.purple.shade700,
    topics: [
      TopicInfo(id: 'sec2_arith_seq', title: 'المتتابعة الحسابية (الحد النوني والمجموع)', formulaHint: 'أدخل الحد الأول (أ)، الأساس (د)، وعدد الحدود (ن)', inputLabels: ['الحد الأول (أ)', 'الأساس (د)', 'عدد الحدود (ن)']),
      TopicInfo(id: 'sec2_log', title: 'حساب اللوغاريتمات (لو س للأساس أ)', formulaHint: 'أدخل العدد (س) والأساس (أ)', inputLabels: ['العدد (س)', 'الأساس (أ)']),
    ],
  ),
  GradeInfo(
    title: 'الصف الثالث الثانوي',
    subtitle: 'التباديل والتوافيق ونظرية ذات الحدين',
    color: Colors.red.shade800,
    topics: [
      TopicInfo(id: 'sec3_perm_comb', title: 'التباديل (ن ل ر) والتوافيق (ن ق ر)', formulaHint: 'أدخل قيمة العلم (ن) وقيمة الدليل (ر)', inputLabels: ['العلم (ن)', 'الدليل (ر)']),
      TopicInfo(id: 'sec3_binomial', title: 'الحد العام في مفكوك ذات الحدين (س + أ)^ن', formulaHint: 'أدخل الأس (ن) ورتبة الحد المطلوب (ر + 1)', inputLabels: ['الأس الكلي (ن)', 'رتبة الحد المطلوب']),
    ],
  ),
];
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
            double x = (v - v) / v;
            finalResult = 'قيمة س = ';
            detailedSteps = '1. ننقل الحد المطلق () بعكس الإشارة:  س = \n2. نقسم على معامل س (): س = ';
            break;
          case 'prep1_power':
            num res = pow(v, v);
            finalResult = 'الناتج = ';
            detailedSteps = 'نضرب الأساس () في نفسه () من المرات = ';
            break;
          case 'prep2_factor':
            double d = v * v - 4 * v;
            if (d < 0) { finalResult = 'غير قابل للتحليل في ح'; detailedSteps = 'المميز =  (سالب).'; }
            else {
              double r1 = (-v + sqrt(d)) / 2, r2 = (-v - sqrt(d)) / 2;
              finalResult = 'الجذران: س =  ، س = ';
              detailedSteps = '1. نبحث عن عددين حاصل ضربهما  ومجموعهما .\n2. القوسان: (س - ()) (س - ())';
            }
            break;
          case 'prep2_roots':
            String sq = v >= 0 ? sqrt(v).toStringAsFixed(3) : 'غير معرف';
            double cb = v >= 0 ? pow(v, 1 / 3).toDouble() : -pow(-v, 1 / 3).toDouble();
            finalResult = 'التربيعي:  | التكعيبي: ';
            detailedSteps = 'الجذر التربيعي =  ، والجذر التكعيبي = ';
            break;
          case 'prep3_quadratic':
            double d = v * v - 4 * v * v;
            if (d < 0) { finalResult = 'مجموعة الحل = فاي (Ø)'; detailedSteps = 'المميز (ب² - 4أجـ) =  (سالب).'; }
            else {
              double x1 = (-v + sqrt(d)) / (2 * v), x2 = (-v - sqrt(d)) / (2 * v);
              finalResult = 'س1 =  ، س2 = ';
              detailedSteps = '1. المميز = \n2. بالقانون العام: س = (-ب ± √المميز) ÷ 2أ\n3. الحلول:  و ';
            }
            break;
          case 'prep3_two_vars':
            double det = v * v - v * v;
            if (det == 0) { finalResult = 'لا يوجد حل وحيد'; detailedSteps = 'محدد المعاملات يساوي صفراً.'; }
            else {
              double x = (v * v - v * v) / det, y = (v * v - v * v) / det;
              finalResult = 'س =  ، ص = ';
              detailedSteps = '1. محدد المعاملات Δ = \n2. س = Δس ÷ Δ = \n3. ص = Δص ÷ Δ = ';
            }
            break;
          case 'sec1_det2':
            double res = (v * v) - (v * v);
            finalResult = 'قيمة المحدد = ';
            detailedSteps = '(القطر الرئيسي ×) - (القطر الآخر ×) = ';
            break;
          case 'sec1_complex':
            int rem = v.toInt() % 4; if (rem < 0) rem += 4;
            String ans = ['1', 'ت', '-1', '-ت'][rem];
            finalResult = 'ت^ = ';
            detailedSteps = 'باقي قسمة الأس () على 4 هو ، إذن الناتج = ';
            break;
          case 'sec2_arith_seq':
            int n = v.toInt();
            double tn = v + (n - 1) * v, sn = (n / 2) * (2 * v + (n - 1) * v);
            finalResult = 'الحد النوني =  | المجموع = ';
            detailedSteps = '1. ح_ = أ + (ن-1)د = \n2. جـ_ = (ن/2)[2أ + (ن-1)د] = ';
            break;
          case 'sec2_log':
            double res = log(v) / log(v);
            finalResult = 'الناتج = ';
            detailedSteps = 'لو() ÷ لو() = ';
            break;
          case 'sec3_perm_comb':
            int n = v.toInt(), r = v.toInt();
            double nPr = fact(n) / fact(n - r), nCr = nPr / fact(r);
            finalResult = 'التباديل =  | التوافيق = ';
            detailedSteps = '1. التباديل = ! ÷ ! = \n2. التوافيق =  ÷ ! = ';
            break;
          case 'sec3_binomial':
            int n = v.toInt(), r = v.toInt() - 1;
            double nCr = fact(n) / (fact(r) * fact(n - r));
            finalResult = 'ح_ =  س^ أ^';
            detailedSteps = 'رتبة الحد = ر+1 ← ر = \nالمعامل = ق = ';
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
