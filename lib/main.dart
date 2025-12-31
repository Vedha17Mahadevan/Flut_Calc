import 'package:flutter/material.dart';

void main() {
  runApp(const CalculatorApp());
}

class CalculatorApp extends StatelessWidget {
  const CalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Calculating with Style',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
      ),
      home: const CalculatorHome(),
    );
  }
}

class CalculatorHome extends StatefulWidget {
  const CalculatorHome({super.key});

  @override
  State<CalculatorHome> createState() => _CalculatorHomeState();
}

class _CalculatorHomeState extends State<CalculatorHome> {
  double num1 = 0;
  double num2 = 0;
  String result = "0";

  final TextEditingController controller1 = TextEditingController();
  final TextEditingController controller2 = TextEditingController();

  void calculate(String operation) {
    num1 = double.tryParse(controller1.text) ?? 0;
    num2 = double.tryParse(controller2.text) ?? 0;

    setState(() {
      switch (operation) {
        case '+':
          result = (num1 + num2).toString();
          break;
        case '-':
          result = (num1 - num2).toString();
          break;
        case '*':
          result = (num1 * num2).toString();
          break;
        case '/':
          result = num2 != 0 ? (num1 / num2).toString() : "Error";
          break;
      }
    });
  }

  void clear() {
    setState(() {
      controller1.clear();
      controller2.clear();
      result = "0";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculating with Style'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: controller1,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Number 1',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: controller2,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Number 2',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                calcButton('+'),
                calcButton('-'),
                calcButton('*'),
                calcButton('/'),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              'Result: $result',
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: clear,
              child: const Text('Clear'),
            ),
          ],
        ),
      ),
    );
  }

  Widget calcButton(String symbol) {
    return ElevatedButton(
      onPressed: () => calculate(symbol),
      child: Text(
        symbol,
        style: const TextStyle(fontSize: 20),
      ),
    );
  }
}
