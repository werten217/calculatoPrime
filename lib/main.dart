import 'package:flutter/material.dart';

void main() {
  runApp(CalculatorApp());
}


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
      case "−":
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


class CalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CalculatorScreen(),
    );
  }
}


class CalculatorScreen extends StatefulWidget {
  @override
  _CalculatorScreenState createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  CalculatorLogic calc = CalculatorLogic();
  String display = "0";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [

          Container(
            padding: EdgeInsets.all(16),
            alignment: Alignment.centerRight,
            child: Text(
              display,
              style: TextStyle(color: Colors.white, fontSize: 64),
            ),
          ),

          Column(
            children: [
              buildButtonRow(
                  ["AC", "±", "%", "÷"],
                  [Colors.grey, Colors.grey, Colors.grey, Colors.orange]),
              buildButtonRow(
                  ["7", "8", "9", "×"],
                  [Colors.grey.shade800, Colors.grey.shade800, Colors.grey.shade800, Colors.orange]),
              buildButtonRow(
                  ["4", "5", "6", "−"],
                  [Colors.grey.shade800, Colors.grey.shade800, Colors.grey.shade800, Colors.orange]),
              buildButtonRow(
                  ["1", "2", "3", "+"],
                  [Colors.grey.shade800, Colors.grey.shade800, Colors.grey.shade800, Colors.orange]),
              buildButtonRow(
                  ["0", ".", "="],
                  [Colors.grey.shade800, Colors.grey.shade800, Colors.orange],
                  isLast: true),
            ],
          ),
        ],
      ),
    );
  }

  Widget buildButtonRow(List<String> texts, List<Color> colors,
      {bool isLast = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: texts.asMap().entries.map((entry) {
        int index = entry.key;
        String text = entry.value;

        return CalcButton(
          text: text,
          color: colors[index],
          flex: (isLast && text == "0") ? 2 : 1,
          onTap: () {
            setState(() {

              if ("0123456789".contains(text)) {
                calc.pressDigit(text);
              } else if (text == ".") {
                calc.pressDot();
              } else if ("+-×÷−".contains(text)) {
                calc.pressOperation(text);
              } else if (text == "=") {
                calc.pressEqual();
              } else if (text == "AC") {
                calc.pressClear();
              } else if (text == "±") {
                calc.pressToggleSign();
              } else if (text == "%") {
                calc.pressPercent();
              }


              display = calc.display;
            });
          },
        );
      }).toList(),
    );
  }
}


class CalcButton extends StatelessWidget {
  final String text;
  final Color color;
  final int flex;
  final VoidCallback onTap;

  CalcButton({
    required this.text,
    required this.color,
    this.flex = 1,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: AspectRatio(
          aspectRatio: (flex == 2) ? 2 : 1,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              shape: StadiumBorder(),
              backgroundColor: color,
              padding: EdgeInsets.all(20),
            ),
            onPressed: onTap,
            child: Text(
              text,
              style: TextStyle(fontSize: 28, color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}