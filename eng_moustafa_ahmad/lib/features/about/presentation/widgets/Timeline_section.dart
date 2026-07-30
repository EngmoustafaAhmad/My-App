import 'package:flutter/material.dart';

class TimelineSection extends StatelessWidget {
  const TimelineSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 100),
      child: Column(
        children: const [
          _TimelineItem(year: "2023", title: "Flutter Developer"),
          _TimelineItem(year: "2024", title: "Clean Architecture Focus"),
          _TimelineItem(year: "2025", title: "AI Integration"),
        ],
      ),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final String year;
  final String title;

  const _TimelineItem({
    required this.year,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Text(year,
                style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
          Container(width: 2, height: 40, color: Colors.deepPurple),
          const SizedBox(width: 20),
          Text(title),
        ],
      ),
    );
  }
}