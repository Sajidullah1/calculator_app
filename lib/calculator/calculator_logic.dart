import 'package:math_expressions/math_expressions.dart';

class CalculatorLogic {
  String _input = "";
  String _result = "0";

  String get input => _input;
  String get result => _result;

  void addInput(String value) {
    _input += value;
  }

  void clear() {
    _input = "";
    _result = "0";
  }

  void backspace() {
    if (_input.isNotEmpty) {
      _input = _input.substring(0, _input.length - 1);
    }
  }

  void calculate() {
    try {
      String expression = _input
          .replaceAll('×', '*')
          .replaceAll('÷', '/');

      Parser p = Parser();
      Expression exp = p.parse(expression);
      ContextModel cm = ContextModel();

      double eval = exp.evaluate(EvaluationType.REAL, cm);

      _result = eval.toString();
    } catch (e) {
      _result = "Error";
    }
  }
}