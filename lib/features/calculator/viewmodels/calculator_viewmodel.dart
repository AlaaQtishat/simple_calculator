import 'package:math_expressions/math_expressions.dart';

class CalculatorViewModel {
  String display = "0";

  void buttonPressed(String buttonText) {
    if (buttonText == "RESET") {
      display = "0";
    } else if (buttonText == "DEL") {
      if (display == "Error") {
        display = "0";
      } else if (display.length > 1) {
        display = display.substring(0, display.length - 1);
      } else {
        display = "0";
      }
    } else if (buttonText == "=") {
      display = _calculateResult(display);
    } else if ((display == "0" || display == "Error") &&
        _isNumber(buttonText)) {
      display = buttonText;
    } else {
      display += buttonText;
    }
  }

  bool _isNumber(String str) {
    return double.tryParse(str) != null;
  }

  String _calculateResult(String equation) {
    try {
      String finalEquation = equation.replaceAll('x', '*');

      GrammarParser p = GrammarParser();

      Expression exp = p.parse(finalEquation);

      ContextModel cm = ContextModel();

      RealEvaluator evaluator = RealEvaluator(cm);

      double eval = evaluator.evaluate(exp).toDouble();

      return _formatResult(eval);
    } catch (e) {
      return "Error";
    }
  }

  String _formatResult(double result) {
    if (result == result.toInt()) {
      return result.toInt().toString();
    }
    return result.toString();
  }
}
