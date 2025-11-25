import 'package:center_for_you/data/models/course/course_model.dart';
import 'package:center_for_you/presentations/user/widgets/course_item.dart';
import 'package:flutter/material.dart';

class CoursesScreen extends StatelessWidget {
  const CoursesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // لاحقاً هتربطها من Firestore
    final List<Course> courses = [];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Courses'),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: courses.isEmpty
          ? const Center(child: Text("No courses available yet"))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: courses.length,
              itemBuilder: (context, index) =>
                  CourseItem(course: courses[index]),
            ),
    );
  }
}
