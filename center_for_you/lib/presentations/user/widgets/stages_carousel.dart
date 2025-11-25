import 'package:center_for_you/data/models/models.dart';
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class StagesCarousel extends StatelessWidget {
  final List<StageModel> stages;
  const StagesCarousel({super.key, required this.stages});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: stages.length,
        padding: const EdgeInsets.symmetric(horizontal: 4),
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final s = stages[index];
          return GestureDetector(
            onTap: () {},
            child: Container(
              width: 140,
              decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
              padding: const EdgeInsets.all(12),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Container(width: 40, height: 40, decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
                    child: Center(child: Text(s.icon, style: const TextStyle(fontSize: 20)))),
                  const SizedBox(width: 8),
                  Expanded(child: Text(s.title, style: const TextStyle(fontWeight: FontWeight.w600))),
                ]),
                const SizedBox(height: 10),
                Text(s.subtitle, style: TextStyle(color: AppColors.textMuted, fontSize: 12)),
              ]),
            ),
          );
        },
      ),
    );
  }
}
