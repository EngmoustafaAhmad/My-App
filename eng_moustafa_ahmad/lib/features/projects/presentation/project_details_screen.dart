import 'package:eng_moustafa_ahmad/core/widgets/Sider.dart';
import 'package:eng_moustafa_ahmad/core/widgets/header.dart';
import 'package:eng_moustafa_ahmad/features/projects/domain/entities/project_entity.dart';
import 'package:flutter/material.dart';

class ProjectDetailsScreen extends StatelessWidget {
  final ProjectEntity project;
  const ProjectDetailsScreen({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: Header(isTabBar: true,),
      drawer: sider(),
      backgroundColor: Colors.black,
      body: TabBarView(
        children: [
          Container(
            color: Colors.black,
            child: Column(
              children: [
                Text("code")
              ],
              
            ),
          ),
          Container(
            color: Colors.black,
            child: Column(
              children: [
                Text("preview")
              ],
            ),
          )
        ]
        ),
    );
  }
}