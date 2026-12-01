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

