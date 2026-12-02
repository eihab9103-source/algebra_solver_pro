import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

class ScientificCalculatorScreen extends StatefulWidget {
  const ScientificCalculatorScreen({super.key});
  @override
  State<ScientificCalculatorScreen> createState() => _ScientificCalculatorScreenState();
}

class _ScientificCalculatorScreenState extends State<ScientificCalculatorScreen> {
  String _expression = '';
  String _result = '0';

  void _onPressed(String text) {
    setState(() {
      if (text == 'C') { _expression = ''; _result = '0'; }
      else if (text == '⌫') { if (_expression.isNotEmpty) _expression = _expression.substring(0, _expression.length - 1); }
      else if (text == '=') { _evaluate(); }
      else if (text == '√') { _expression += 'sqrt('; }
      else if (text == 'sin' || text == 'cos' || text == 'tan' || text == 'ln') { _expression += '$text('; }
      else if (text == 'log') { _expression += 'log(10,'; }
      else if (text == 'x²') { _expression += '^2'; }
      else if (text == 'π') { _expression += '3.14159265'; }
      else { _expression += text; }
    });
  }

  void _evaluate() {
    if (_expression.isEmpty) return;
    try {
      String finalExp = _expression.replaceAll('×', '*').replaceAll('÷', '/');
      int open = '('.allMatches(finalExp).length, close = ')'.allMatches(finalExp).length;
      if (open > close) finalExp += ')' * (open - close);
      double eval = Parser().parse(finalExp).evaluate(EvaluationType.REAL, ContextModel());
      _result = eval.toStringAsFixed(6).replaceAll(RegExp(r'([.]*0+)(?!.*\d)'), '');
    } catch (e) { _result = 'صيغة غير صحيحة'; }
  }

  Widget _buildBtn(String label, {Color? bg, Color? fg}) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(4.0),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: bg ?? Colors.grey.shade200, foregroundColor: fg ?? Colors.black87, padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
          onPressed: () => _onPressed(label),
          child: Text(label, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الآلة الحاسبة العلمية المتطورة', style: TextStyle(color: Colors.white, fontSize: 16)), backgroundColor: Colors.teal.shade800, iconTheme: const IconThemeData(color: Colors.white)),
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: Container(
              width: double.infinity, padding: const EdgeInsets.all(20), color: Colors.grey.shade900,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end, crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  SingleChildScrollView(scrollDirection: Axis.horizontal, child: Text(_expression.isEmpty ? '0' : _expression, style: const TextStyle(color: Colors.white70, fontSize: 26))),
                  const SizedBox(height: 10),
                  SingleChildScrollView(scrollDirection: Axis.horizontal, child: Text(_result, style: const TextStyle(color: Colors.amberAccent, fontSize: 38, fontWeight: FontWeight.bold))),
                ],
              ),
            ),
          ),
          Expanded(
            flex: 5,
            child: Container(
              padding: const EdgeInsets.all(8), color: Colors.white,
              child: Column(
                children: [
                  Expanded(child: Row(children: [_buildBtn('sin', bg: Colors.blueGrey.shade100), _buildBtn('cos', bg: Colors.blueGrey.shade100), _buildBtn('tan', bg: Colors.blueGrey.shade100), _buildBtn('√', bg: Colors.blueGrey.shade100), _buildBtn('^', bg: Colors.blueGrey.shade100)])),
                  Expanded(child: Row(children: [_buildBtn('log', bg: Colors.blueGrey.shade100), _buildBtn('ln', bg: Colors.blueGrey.shade100), _buildBtn('x²', bg: Colors.blueGrey.shade100), _buildBtn('(', bg: Colors.blueGrey.shade100), _buildBtn(')', bg: Colors.blueGrey.shade100)])),
                  Expanded(child: Row(children: [_buildBtn('7'), _buildBtn('8'), _buildBtn('9'), _buildBtn('⌫', bg: Colors.orange.shade100, fg: Colors.deepOrange), _buildBtn('C', bg: Colors.red.shade100, fg: Colors.red)])),
                  Expanded(child: Row(children: [_buildBtn('4'), _buildBtn('5'), _buildBtn('6'), _buildBtn('×', bg: Colors.teal.shade50, fg: Colors.teal.shade900), _buildBtn('÷', bg: Colors.teal.shade50, fg: Colors.teal.shade900)])),
                  Expanded(child: Row(children: [_buildBtn('1'), _buildBtn('2'), _buildBtn('3'), _buildBtn('+', bg: Colors.teal.shade50, fg: Colors.teal.shade900), _buildBtn('-', bg: Colors.teal.shade50, fg: Colors.teal.shade900)])),
                  Expanded(child: Row(children: [_buildBtn('0'), _buildBtn('.'), _buildBtn('π', bg: Colors.blueGrey.shade100), _buildBtn('=', bg: Colors.teal.shade700, fg: Colors.white)])),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
