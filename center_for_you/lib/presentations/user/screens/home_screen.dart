import 'package:center_for_you/core/constants/app_colors.dart';
import 'package:center_for_you/data/models/models.dart';
import 'package:center_for_you/presentations/user/widgets/center_info_card.dart';
import 'package:center_for_you/presentations/user/widgets/post_card.dart';
import 'package:center_for_you/presentations/user/widgets/stages_carousel.dart';
import 'package:flutter/material.dart';


class HomeScreen extends StatelessWidget {
  final CenterInfo centerInfo;
  final List<Post> posts;
  final List<StageModel> stages;

  const HomeScreen({
    super.key,
    required this.centerInfo,
    required this.posts,
    required this.stages,
  });
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Center for You', style: TextStyle(color: AppColors.textPrimary,fontSize: 24)),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none, color: AppColors.textMuted)),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: CircleAvatar(radius: 16, backgroundColor: AppColors.primary, child: const Text('M', style: TextStyle(color: Colors.white))),
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        children: [
          CenterInfoCard(info: centerInfo),
          const SizedBox(height: 16),
          const Text('School Stages', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          StagesCarousel(stages: stages),          
          const SizedBox(height: 20),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const Text('Announcements', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            TextButton(onPressed: () {}, child: const Text('See all'))
          ]),
          const SizedBox(height: 8),
          Column(
            children: posts.map((p) => Padding(padding: const EdgeInsets.only(bottom: 12), child: PostCard(post: p))).toList(),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
