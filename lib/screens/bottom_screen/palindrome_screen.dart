import 'package:flutter/material.dart';

class PalindromeScreen extends StatefulWidget {
  const PalindromeScreen({super.key});

  @override
  State<PalindromeScreen> createState() => _PalindromeScreenState();
}

class _PalindromeScreenState extends State<PalindromeScreen> {
  final TextEditingController _numberController = TextEditingController();
  String _message = '';

  void _checkPalindrome() {
    final String value = _numberController.text.trim();
    final String reversed = value.split('').reversed.join();

    setState(() {
      if (value.isEmpty) {
        _message = 'Enter a number or text to check.';
      } else if (value == reversed) {
        _message = '$value is a palindrome.';
      } else {
        _message = '$value is not a palindrome.';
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
            'Palindrome Checker',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _numberController,
            keyboardType: TextInputType.text,
            decoration: const InputDecoration(
              labelText: 'Enter number or text',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _checkPalindrome,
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
