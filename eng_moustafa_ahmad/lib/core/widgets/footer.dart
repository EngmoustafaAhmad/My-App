import 'package:eng_moustafa_ahmad/features/home/presentation/widgets/custome_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).colorScheme.secondary,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 40),
      child: Column(
        children: [
          // MAIN GRID
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // IDENTITY
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    CustomeText(
                      text: "Moustafa",
                      type: TextType.small,
                      weight: FontWeight.bold,
                    ),
                    Gap(8),
                    CustomeText(
                      text: "Flutter & Frontend Developer",
                    ),
                    Gap(8),
                    CustomeText(
                      text: "Building scalable and clean applications",
                    ),
                    Gap(8),
                    CustomeText(
                      text: "Based in Egypt — Remote & freelance friendly",
                      type: TextType.small,
                    ),
                  ],
                ),
              ),
              Gap(20),
              // SERVICES
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    CustomeText(
                      text: "Services",
                      weight: FontWeight.bold,
                    ),
                    Gap(12),
                    CustomeText(text: "Mobile App Development"),
                    Gap(8),
                    CustomeText(text: "Flutter Web Apps"),
                    Gap(8),
                    CustomeText(text: "UI Implementation"),
                    Gap(8),
                    CustomeText(text: "State Management (Bloc)"),
                  ],
                ),
              ),
              Gap(20),
              // QUICK LINKS
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    CustomeText(
                      text: "Quick Links",
                      weight: FontWeight.bold,
                    ),
                    Gap(12),
                    CustomeText(text: "Home"),
                    Gap(8),
                    CustomeText(text: "Projects"),
                    Gap(8),
                    CustomeText(text: "Blog"),
                    Gap(8),
                    CustomeText(text: "Contact"),
                  ],
                ),
              ),
              Gap(20),
              // CONTACT
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: const [
                    CustomeText(
                      text: "Contact",
                      weight: FontWeight.bold,
                    ),
                    Gap(12),
                    CustomeText(text: "Email"),
                    Gap(8),
                    CustomeText(text: "Download CV"),
                    Gap(8),
                    CustomeText(
                      text: "Let’s work together",
                      color: Colors.greenAccent,
                    ),
                  ],
                ),
              ),
            ],
          ),

          const Gap(40),
          const Divider(color: Colors.grey),

          // BOTTOM INFO
          const Gap(20),
          Column(
            children: const [
              CustomeText(
                text: "Built with Flutter • Dart • Bloc",
                type: TextType.small,
              ),
              Gap(6),
              CustomeText(
                text: "Available for remote work",
                type: TextType.small,
              ),
              Gap(6),
              CustomeText(
                text: "Portfolio v1.0 • Last updated Feb 2026 • ↑ Back to top",
                type: TextType.small,
              ),
            ],
          ),

          const Gap(16),

          // COPYRIGHT
          const CustomeText(
            text: "© 2026 Moustafa Ahmed. All rights reserved.",
            type: TextType.small,
          ),
        ],
      ),
    );
  }
}

