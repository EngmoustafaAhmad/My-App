import 'package:eng_moustafa_ahmad/features/about/presentation/widgets/tech_chip.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

class AiTab extends StatelessWidget {
  const AiTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Gap(20),

        const Text(
          "AI Interests",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const Gap(20),

        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: const [
            TechChip(label: "Machine Learning"),
            TechChip(label: "Deep Learning"),
            TechChip(label: "Natural Language Processing"),
            TechChip(label: "AI Integration with Apps"),
          ],
        ),

        const Gap(40),

        const Text(
          "Future Direction",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const Gap(20),

        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: const [
            TechChip(label: "Intelligent Applications"),
            TechChip(label: "Data-Driven Solutions"),
            TechChip(label: "Automation Systems"),
            TechChip(label: "AI + Mobile Fusion"),
          ],
        ),
      ],
    );
  }
}