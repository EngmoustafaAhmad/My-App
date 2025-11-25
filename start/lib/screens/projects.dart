import 'package:flutter/material.dart';
import 'package:start/widgets/projectscard.dart';
class Projects extends StatefulWidget {
  const Projects({super.key});

  @override
  State<Projects> createState() => _ProjectsState();
}

class _ProjectsState extends State<Projects> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: 
        ProjectsCard(),
    );
  }
}
