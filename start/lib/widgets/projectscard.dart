import 'package:flutter/material.dart';
import 'package:start/projects_screens/ecommerce.dart';
import 'package:url_launcher/url_launcher.dart';

/// Model Class
class Item {
  String? title;
  String? paragraph;
  String? imageUrl;
  String? githubUrl;

  Item(this.title, this.paragraph, this.imageUrl, this.githubUrl);
}

/// Projects List
List<Item> myProjects = [
  Item(
    "Ecommerce",
    "Shopping app for electronic devices",
    "assets/eccommerce.png",
    "https://github.com/EngmoustafaAhmad",
  ),
  Item(
    "Emergency App",
    "Emergency help & alerts",
    "assets/app emergency.jpg",
    "https://github.com/EngmoustafaAhmad",
  ),
  Item(
    "Courses",
    "Online courses platform",
    "assets/courses.png",
    "https://github.com/EngmoustafaAhmad",
  ),
  Item(
    "CarBought",
    "Car buying platform",
    "assets/carbought.jpeg",
    "https://github.com/EngmoustafaAhmad",
  ),
  Item(
    "Fitness",
    "Workout & health app",
    "assets/fitness.jpeg",
    "https://github.com/EngmoustafaAhmad",
  ),
];

/// Widget
class ProjectsCard extends StatefulWidget {
  const ProjectsCard({super.key});

  @override
  State<ProjectsCard> createState() => _ProjectsCardState();
}

class _ProjectsCardState extends State<ProjectsCard> {
  /// Function to open URL
  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  /// Function that builds one project card
  Widget buildProjectCard(Item project, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      child: Card(
        
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            children: [
              Row(
                children: [
                  /// project image
                  Container(
                    height: 100,
                    width: 140,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Image.asset(project.imageUrl!, fit: BoxFit.fill),
                  ),
                  const SizedBox(width: 10),
      
                  /// title + paragraph
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(project.title ?? "",
                            style: const TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 5),
                        Text(project.paragraph ?? ""),
                        Container(
                          width: double.infinity,
                          margin: EdgeInsets.only(top: 5),
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[300],
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(4)),
                            ),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const Ecommerce(), // صفحة التفاصيل
                                ),
                              );
                            },
                            child: const Text("View Details"),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
              const SizedBox(height: 10),
      
              /// Buttons Row
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4)),
                      ),
                      onPressed: () {
                        _launchURL(project.githubUrl!);
                      },
                      child: const Text("View on GitHub"),
                    ),
                  ),
      
                  
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  /// main build
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: myProjects.length,
      itemBuilder: (context, index) {
        return buildProjectCard(myProjects[index], context);
      },
    );
  }
}
