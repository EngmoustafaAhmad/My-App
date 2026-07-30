import 'package:eng_moustafa_ahmad/features/about/presentation/widgets/tech_chip.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

class BasicsTab extends StatelessWidget {
  const BasicsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Gap(20),

        const Text(
          "Core Strengths",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const Gap(20),

        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: const [
            
            TechChip(label: "Problem Solving"),
            TechChip(label: "Architecture Thinking"),
            TechChip(label: "Clean Code"),
            TechChip(label: "Scalability"),
            TechChip(label: "Performance Optimization"),
            TechChip(label: "Continuous Learning"),
          ],
        ),

        const Gap(40),

        const Text(
          "Vision & Values",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const Gap(20),

        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: const [
            TechChip(label: "User-Centered Design"),
            TechChip(label: "Impact-Driven Development"),
            TechChip(label: "Long-Term Maintainability"),
            TechChip(label: "Growth Mindset"),
          ],
        ),
      ],
    );
  }
}