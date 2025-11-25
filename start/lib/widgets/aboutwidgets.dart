import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class AboutWidgets extends StatelessWidget {
  const AboutWidgets({super.key});

  @override
  Widget build(BuildContext context) {
    return const CardAbout();
  }
}

class CardAbout extends StatelessWidget {
  const CardAbout({super.key});

  final List<Map<String, dynamic>> cardAboutList = const [
    {"flex": 4, "icon": FontAwesomeIcons.flutter, "size": 30.0, "title": "Flutter"},
    {"flex": 3, "icon": FontAwesomeIcons.globe, "size": 30.0, "title": "Web"},
    {"flex": 3, "icon": FontAwesomeIcons.database, "size": 30.0, "title": "Data"},
    {"flex": 5, "icon": FontAwesomeIcons.lock, "size": 30.0, "title": "Security"},
  ];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: cardAboutList.map((item) {
        return Expanded(
          flex: item["flex"] as int,
          child: Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            margin: const EdgeInsets.all(4),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(item["icon"] as IconData,
                      size: item["size"] as double, color: Colors.blue),
                  const SizedBox(height: 8),
                  Text(
                    item["title"] as String,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
