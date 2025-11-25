import 'package:center_for_you/core/constants/app_colors.dart';
import 'package:center_for_you/data/models/course/course_model.dart';
import 'package:flutter/material.dart';

class CourseItem extends StatelessWidget {
  final Course course;
  final bool isEnrolled;
  final VoidCallback? onTap;

  const CourseItem({
    super.key,
    required this.course,
    this.isEnrolled = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: isEnrolled ? onTap : () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('contact 01025659925 to enrolle course📚')),
        );
      },
      borderRadius: BorderRadius.circular(12),
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 6,
              offset: const Offset(0, 2),
            )
          ],
        ),
        child: Row(
          children: [
            // Thumbnail
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                course.thumbnailUrl,
                height: 70,
                width: 90,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 70,
                  width: 90,
                  color: AppColors.accent.withOpacity(0.2),
                  child: const Icon(Icons.menu_book, size: 32, color: AppColors.primary),
                ),
              ),
            ),

            const SizedBox(width: 12),

            // Course Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    course.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),

            // Play / Lock Icon
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: isEnrolled ? AppColors.primary : AppColors.textMuted.withOpacity(0.3),
                shape: BoxShape.circle,
              ),
              child: Icon(
                isEnrolled ? Icons.play_arrow_rounded : Icons.lock_outline,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
