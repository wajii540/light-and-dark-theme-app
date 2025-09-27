import 'package:flutter/material.dart';

class Info extends StatelessWidget {
  const Info({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          'How it works',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
        SizedBox(height: 8),
        Text(
          '• Jab aap Dark/Light mode change karte ho, app turant theme update karti hai.'
          '\n• Ye preference SharedPreferences me save hoti hai.'
          '\n• App dobara open karne par wahi saved theme apply hoti hai.',
        ),
      ],
    );
  }
}
