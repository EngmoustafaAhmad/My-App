import 'package:flutter/material.dart';

class ValuesSection extends StatelessWidget {
  const ValuesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 100),
      child: GridView.count(
        crossAxisCount: 3,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisSpacing: 30,
        mainAxisSpacing: 30,
        children: const [
          ValueCard(icon: Icons.speed, title: "Performance"),
          ValueCard(icon: Icons.architecture, title: "Architecture Thinking"),
          ValueCard(icon: Icons.trending_up, title: "Scalability"),
          ValueCard(icon: Icons.psychology, title: "Problem Solving"),
          ValueCard(icon: Icons.school, title: "Continuous Learning"),
        ],
      ),
    );
  }
}


class ValueCard extends StatelessWidget {
  final IconData icon;
  final String title;

  const ValueCard({
    super.key,
    required this.icon,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Theme.of(context).cardColor,
        boxShadow: [
          BoxShadow(
            blurRadius: 15,
            offset: const Offset(0, 8),
            color: Colors.black.withOpacity(0.08),
          )
        ],
      ),
      child: Column(
        children: [
          Icon(icon, size: 40, color: Colors.deepPurple),
          const SizedBox(height: 20),
          Text(title, textAlign: TextAlign.center),
        ],
      ),
    );
  }
}