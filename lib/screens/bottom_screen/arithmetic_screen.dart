import 'package:flutter/material.dart';

class ArithmeticScreen extends StatefulWidget {
  const ArithmeticScreen({super.key});

  @override
  State<ArithmeticScreen> createState() => _ArithmeticScreenState();
}

class _ArithmeticScreenState extends State<ArithmeticScreen> {
  final TextEditingController _firstController = TextEditingController();
  final TextEditingController _secondController = TextEditingController();
  String _operator = '+';
  String _result = '';

  void _calculate() {
    final double first = double.tryParse(_firstController.text) ?? 0;
    final double second = double.tryParse(_secondController.text) ?? 0;
    double value;

    switch (_operator) {
      case '-':
        value = first - second;
        break;
      case '×':
        value = first * second;
        break;
      case '÷':
        value = second == 0 ? double.nan : first / second;
        break;
      default:
        value = first + second;
    }

    setState(() {
      _result = second == 0 && _operator == '÷'
          ? 'Cannot divide by zero'
          : 'Result: ${value.toStringAsFixed(2)}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Arithmetic Calculator',
            style: TextStyle(fontSize: 22, fontFamily:'Montserrat Bold Italic'),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _firstController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'First number',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _secondController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Second number',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: _operator,
            decoration: const InputDecoration(
              labelText: 'Operation',
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(value: '+', child: Text('Add (+)')),
              DropdownMenuItem(value: '-', child: Text('Subtract (-)')),
              DropdownMenuItem(value: '×', child: Text('Multiply (×)')),
              DropdownMenuItem(value: '÷', child: Text('Divide (÷)')),
            ],
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  _operator = value;
                });
              }
            },
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _calculate,
            child: const Text('Calculate'),
          ),
          const SizedBox(height: 16),
          Text(
            _result,
            style: const TextStyle(fontSize: 18),
          ),
        ],
      ),
    );
  }
}