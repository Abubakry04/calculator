import 'package:flutter/foundation.dart';

class CalculatorProvider extends ChangeNotifier {
  String _display = '0';
  double? _firstOperand;
  String? _operator;
  bool _shouldResetDisplay = false;

  String get display => _display;

  // Handle number or operator input
  void onButtonPressed(String value) {
    if (_isDigit(value)) {
      _inputDigit(value);
    } else if (_isOperator(value)) {
      _setOperator(value);
    } else if (value == '=') {
      _calculate();
    } else if (value == '.') {
      _addDecimalPoint();
    } else if (value == '⌫') {
      _backspace();
    }
    notifyListeners();
  }

  bool _isDigit(String value) => RegExp(r'^[0-9]$').hasMatch(value);
  bool _isOperator(String value) => ['+', '-', 'x', '÷'].contains(value);

  void _inputDigit(String digit) {
    if (_shouldResetDisplay) {
      _display = digit;
      _shouldResetDisplay = false;
    } else {
      if (_display == '0') {
        _display = digit;
      } else {
        _display += digit;
      }
    }
  }

  void _setOperator(String op) {
    _firstOperand = double.tryParse(_display);
    _operator = op;
    _shouldResetDisplay = true;
  }

  void _calculate() {
    if (_firstOperand == null || _operator == null) return;

    double secondOperand = double.tryParse(_display) ?? 0;
    double result = 0;

    switch (_operator) {
      case '+':
        result = _firstOperand! + secondOperand;
        break;
      case '-':
        result = _firstOperand! - secondOperand;
        break;
      case 'x':
        result = _firstOperand! * secondOperand;
        break;
      case '÷':
        result = secondOperand != 0 ? _firstOperand! / secondOperand : double.nan;
        break;
    }

    _display = result.toStringAsFixed(result.truncateToDouble() == result ? 0 : 2);
    _firstOperand = null;
    _operator = null;
    _shouldResetDisplay = true;
  }

  void _addDecimalPoint() {
    if (!_display.contains('.')) {
      _display += '.';
    }
  }

  void _backspace() {
    if (_display.length > 1) {
      _display = _display.substring(0, _display.length - 1);
    } else {
      _display = '0';
    }
  }

  void clear() {
    _display = '0';
    _firstOperand = null;
    _operator = null;
    _shouldResetDisplay = false;
  }
}
