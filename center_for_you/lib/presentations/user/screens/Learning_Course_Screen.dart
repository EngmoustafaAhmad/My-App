import 'package:center_for_you/data/models/course/course_model.dart';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class LearningCourseScreen extends StatefulWidget {
  final Course course;

  const LearningCourseScreen({super.key, required this.course});

  @override
  State<LearningCourseScreen> createState() => _LearningCourseScreenState();
}

class _LearningCourseScreenState extends State<LearningCourseScreen> {
  late VideoPlayerController _controller;
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _initializeVideo(widget.course.videos.first);
  }

  void _initializeVideo(String url) {
    _controller = VideoPlayerController.network(url)
      ..initialize().then((_) {
        setState(() {});
        _controller.play();
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _changeVideo(int index) {
    setState(() {
      selectedIndex = index;
      _controller.pause();
      _controller.dispose();
      _initializeVideo(widget.course.videos[index]);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.course.title)),
      body: Column(
        children: [
          // الفيديو الأساسي
          AspectRatio(
            aspectRatio: _controller.value.isInitialized
                ? _controller.value.aspectRatio
                : 16 / 9,
            child: _controller.value.isInitialized
                ? VideoPlayer(_controller)
                : const Center(child: CircularProgressIndicator(color: Colors.deepPurple,)),
          ),

          const SizedBox(height: 12),

          // قائمة الدروس
          Expanded(
            child: ListView.builder(
              itemCount: widget.course.videos.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Icon(
                    selectedIndex == index
                        ? Icons.play_circle_fill
                        : Icons.play_circle_outline,
                    color: selectedIndex == index ? Colors.deepPurple : Colors.grey,
                  ),
                  title: Text("Lesson ${index + 1}"),
                  onTap: () => _changeVideo(index),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
