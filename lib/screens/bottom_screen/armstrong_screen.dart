import 'package:flutter/material.dart';
import 'dart:math';

class ArmstrongScreen extends StatefulWidget {
  const ArmstrongScreen({super.key});

  @override
  State<ArmstrongScreen> createState() => _ArmstrongScreenState();
}

class _ArmstrongScreenState extends State<ArmstrongScreen> {
  final TextEditingController _numberController = TextEditingController();
  String _message = '';

  void _checkArmstrong() {
    final int number = int.tryParse(_numberController.text) ?? 0;
    final String digits = number.toString();
    final int power = digits.length;
    final int sum = digits.split('').map(int.parse).map((d) {
      return pow(d, power).toInt();
    }).fold(0, (prev, value) => prev + value);

    setState(() {
      if (sum == number) {
        _message = '$number is an Armstrong number.';
      } else {
        _message = '$number is not an Armstrong number.';
      }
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
            'Armstrong Number Checker',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _numberController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Enter number',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _checkArmstrong,
            child: const Text('Check'),
          ),
          const SizedBox(height: 16),
          Text(
            _message,
            style: const TextStyle(fontSize: 18),
          ),
        ],
      ),
    );
  }
}
