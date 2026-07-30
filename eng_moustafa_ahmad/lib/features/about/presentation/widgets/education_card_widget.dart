// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

class EducationCard extends StatelessWidget {
  final String degree;
  final String school;
  final String year;

  const EducationCard({
    super.key,
    required this.degree,
    required this.school,
    required this.year,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.grey[900],
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: const Icon(Icons.school, color: Colors.blueAccent),
        title: Text(degree, style: const TextStyle(color: Colors.white)),
        subtitle: Text("$school • $year",
            style: const TextStyle(color: Colors.white70)),
      ),
    );
  }
}
