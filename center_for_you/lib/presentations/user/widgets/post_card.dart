import 'package:center_for_you/data/models/models.dart';
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class PostCard extends StatelessWidget {
  final Post post;
  const PostCard({super.key, required this.post});
  
  String get date => "now";

  @override
  Widget build(BuildContext context) {
   // final date = DateFormat.yMMMd().format(post.date);
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(children: [
          Container(width: 78, height: 64, decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.08), borderRadius: BorderRadius.circular(8))),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(post.title, style: const TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            Text(post.content, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: AppColors.textMuted)),
            const SizedBox(height: 8),
            Text(date, style: TextStyle(color: AppColors.textMuted, fontSize: 12)),
          ]))
        ]),
      ),
    );
  }
}
