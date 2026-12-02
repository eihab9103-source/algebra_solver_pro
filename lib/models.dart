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
    title: 'الصف الأول الإعدادي (المطور)',
    subtitle: 'التفكير الجبري والمعادلات الخطية',
    color: Colors.blue.shade700,
    topics: [
      TopicInfo(id: 'prep1_linear', title: 'حل المعادلات الخطية والتطبيقات الحياتية', formulaHint: 'الصورة: أ س + ب = جـ (أدخل المعاملات)', inputLabels: ['معامل س (أ)', 'الحد المطلق (ب)', 'الناتج (جـ)']),
      TopicInfo(id: 'prep1_power', title: 'الأسس الصحيحة والقوى والنمذجة', formulaHint: 'أدخل الأساس (أ) والأس (ن)', inputLabels: ['الأساس (أ)', 'الأس (ن)']),
    ],
  ),
  GradeInfo(
    title: 'الصف الثاني الإعدادي (المطور)',
    subtitle: 'الأعداد الحقيقية والتحليل الجبري',
    color: Colors.teal.shade700,
    topics: [
      TopicInfo(id: 'prep2_roots', title: 'الأعداد الحقيقية والجذور التربيعية والتكعيبية', formulaHint: 'أدخل العدد الحقيقي لحساب جذوره وتقريبه', inputLabels: ['العدد (س)']),
      TopicInfo(id: 'prep2_factor', title: 'تحليل المقادير الجبرية الثلاثية', formulaHint: 'س² + ب س + جـ (أدخل ب، جـ)', inputLabels: ['معامل س (ب)', 'الحد المطلق (جـ)']),
    ],
  ),
  GradeInfo(
    title: 'الصف الثالث الإعدادي (المطور)',
    subtitle: 'الدوال التربيعية والمعادلات الآنية',
    color: Colors.green.shade700,
    topics: [
      TopicInfo(id: 'prep3_quadratic', title: 'الدالة التربيعية والقانون العام', formulaHint: 'أ س² + ب س + جـ = 0', inputLabels: ['معامل س² (أ)', 'معامل س (ب)', 'الحد المطلق (جـ)']),
      TopicInfo(id: 'prep3_two_vars', title: 'حل نظام معادلتين خطيتين في متغيرين', formulaHint: 'أدخل معاملات المعادلة الأولى ثم الثانية', inputLabels: ['أ1', 'ب1', 'جـ1', 'أ2', 'ب2', 'جـ2']),
    ],
  ),
  GradeInfo(
    title: 'الصف الأول الثانوي (النظام الحديث)',
    subtitle: 'الأعداد المركبة والمصفوفات والمحددات',
    color: Colors.orange.shade800,
    topics: [
      TopicInfo(id: 'sec1_complex', title: 'مقدمة في الأعداد المركبة وقوى (ت^ن)', formulaHint: 'أدخل الأس الصحيح (ن) للعدد التخيلي ت', inputLabels: ['الأس (ن)']),
      TopicInfo(id: 'sec1_det2', title: 'المحددات وحل الأنظمة (محدد 2 × 2)', formulaHint: 'الصف الأول (أ، ب) والصف الثاني (جـ، د)', inputLabels: ['أ (صف1 عمود1)', 'ب (صف1 عمود2)', 'جـ (صف2 عمود1)', 'د (صف2 عمود2)']),
    ],
  ),
  GradeInfo(
    title: 'الصف الثاني الثانوي (النظام الحديث)',
    subtitle: 'المتتابعات والدوال اللوغاريتمية',
    color: Colors.purple.shade700,
    topics: [
      TopicInfo(id: 'sec2_arith_seq', title: 'المتتابعات الحسابية والمتسلسلات', formulaHint: 'أدخل الحد الأول (أ)، الأساس (د)، وعدد الحدود (ن)', inputLabels: ['الحد الأول (أ)', 'الأساس (د)', 'عدد الحدود (ن)']),
      TopicInfo(id: 'sec2_log', title: 'الدالة اللوغاريتمية وتطبيقاتها', formulaHint: 'أدخل العدد (س) والأساس (أ)', inputLabels: ['العدد (س)', 'الأساس (أ)']),
    ],
  ),
  GradeInfo(
    title: 'الصف الثالث الثانوي (الثانوية المطورة)',
    subtitle: 'مبدأ العد والتوافيق ونظرية ذات الحدين',
    color: Colors.red.shade800,
    topics: [
      TopicInfo(id: 'sec3_perm_comb', title: 'مبدأ العد والتباديل والتوافيق', formulaHint: 'أدخل قيمة العلم (ن) وقيمة الدليل (ر)', inputLabels: ['العلم (ن)', 'الدليل (ر)']),
      TopicInfo(id: 'sec3_binomial', title: 'نظرية ذات الحدين والحد العام', formulaHint: 'أدخل الأس الكلي (ن) ورتبة الحد المطلوب', inputLabels: ['الأس الكلي (ن)', 'رتبة الحد المطلوب']),
    ],
  ),
];
