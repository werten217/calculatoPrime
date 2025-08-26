class CalculatorLogic {
  String _currentInput = "0";
  String _previousInput = "";
  String _operation = "";

  String get display => _currentInput;

  void pressDigit(String digit) {
    if (_currentInput == "0") {
      _currentInput = digit;
    } else {
      _currentInput += digit;
    }
  }

  void pressDot() {
    if (!_currentInput.contains(".")) {
      _currentInput += ".";
    }
  }


  void pressOperation(String operation) {
    _previousInput = _currentInput;
    _operation = operation;
    _currentInput = "0";
  }

  void pressEqual() {
    if (_previousInput.isEmpty || _operation.isEmpty) return;

    double num1 = double.parse(_previousInput);
    double num2 = double.parse(_currentInput);
    double res = 0;

    switch (_operation) {
      case "+":
        res = num1 + num2;
        break;
      case "-":
        res = num1 - num2;
        break;
      case "×":
        res = num1 * num2;
        break;
      case "÷":
        if (num2 != 0) res = num1 / num2;
        break;
    }

    _currentInput = res.toString();
    _previousInput = "";
    _operation = "";
  }


  void pressClear() {
    _currentInput = "0";
    _previousInput = "";
    _operation = "";
  }


  void pressToggleSign() {
    if (_currentInput.startsWith("-")) {
      _currentInput = _currentInput.substring(1);
    } else if (_currentInput != "0") {
      _currentInput = "-$_currentInput";
    }
  }


  void pressPercent() {
    double num = double.parse(_currentInput);
    num = num / 100;
    _currentInput = num.toString();
  }
}