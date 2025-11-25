import 'package:flutter/material.dart';
import 'package:start/widgets/aboutwidgets.dart';

class About extends StatelessWidget {
  const About({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
        child: ListView(
          children: const [
            Text(
              "About Me",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Text(
              "I am a software engineer with a passion for building secure and scalable applications. "
              "With experience in Flutter and web development, I am dedicated to creating innovative "
              "solutions that drive business success.",
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 20),
            AboutWidgets(),
            SizedBox(height: 20),
            Text(
              "Skills",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            SkillTile(title: "Mobile", value: 90, stars: 3),
            SkillTile(title: "Web", value: 60, stars: 3),
            SkillTile(title: "App Security", value: 70, stars: 3),
            SkillTile(title: "Soft Skills", value: 80, stars: 3),
          ],
        ),
      ),
    );
  }
}

class SkillTile extends StatelessWidget {
  final String title;
  final double value;
  final int stars;

  const SkillTile({
    super.key,
    required this.title,
    required this.value,
    required this.stars,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Container(
        
        margin: const EdgeInsets.symmetric(vertical: 5),
        decoration: BoxDecoration(
          
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                flex: 2,
                child: Text(title,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              Expanded(
                flex: 3,
                child: SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    thumbShape: SliderComponentShape.noThumb, // يشيل الذر
                    overlayShape: SliderComponentShape.noOverlay, // يشيل الهالة حوالين الذر
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Slider(
                      inactiveColor: Colors.grey.shade300,
                      min: 0,
                      max: 100,
                      value: value,
                      onChanged: (_) {}, // ممكن تخليها null لو عايز الـ slider ثابت
                    ),
                  ),
                ),
              ),
      
              Expanded(
                flex: 1,
                child: Row(
                  children: List.generate(
                    stars,
                    (index) => Icon(Icons.star,
                        size: 17, color: Colors.grey.shade500),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
