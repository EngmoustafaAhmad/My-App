import 'package:flutter/material.dart';

class QuickStatsSection extends StatelessWidget {
  const QuickStatsSection({super.key});

  Widget statItem(String number, String label) {
    return Column(
      children: [
        Text(number, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text(label),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        statItem("10+", "Projects"),
        statItem("2+", "Years Experience"),
        statItem("5+", "Core Technologies"),
        statItem("100%", "Commitment"),
      ],
    );
  }
}