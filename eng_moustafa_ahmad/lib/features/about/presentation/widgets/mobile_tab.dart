import 'package:eng_moustafa_ahmad/features/about/presentation/widgets/tech_chip.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

class MobileTab extends StatelessWidget {
  const MobileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Gap(20),

        const Text(
          "Technical Stack",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const Gap(20),

        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: const [
            TechChip(label: "Flutter"),
            TechChip(label: "Dart"),
            TechChip(label: "Clean Architecture"),
            TechChip(label: "Bloc / Cubit"),
            TechChip(label: "REST APIs"),
            TechChip(label: "Firebase"),
            TechChip(label: "Responsive UI"),
          ],
        ),

        const Gap(40),

        const Text(
          "Development Focus",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const Gap(20),

        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: const [
            TechChip(label: "Reusable Components"),
            TechChip(label: "Production-Ready Code"),
            TechChip(label: "Scalable Structure"),
            TechChip(label: "App Performance"),
          ],
        ),
      ],
    );
  }
}