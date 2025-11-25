import 'package:center_for_you/data/models/models.dart';
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';

class CenterInfoCard extends StatelessWidget {
  final CenterInfo info;
  const CenterInfoCard({super.key, required this.info});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: AppColors.card,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(children: [
          Container(
              width: 90,
              height: 76,
              decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.12),
              borderRadius: BorderRadius.circular(12),
              image: const DecorationImage(
              image: AssetImage("assets/appIcon.jpg"),
              fit: BoxFit.cover, // يخلي الصورة تملأ المساحة بالكامل
            ),
          ),
        ),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(info.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            const SizedBox(height: 6),
            Text(info.location, style: TextStyle(color: AppColors.textMuted)),
            const SizedBox(height: 8),
            Row(children: [
              const Icon(Icons.person, size: 16),
              const SizedBox(width: 6),
              Text('${info.teachersCount} Teachers', style: const TextStyle(fontSize: 13)),
              const SizedBox(width: 12),
              const Icon(Icons.location_on, size: 16),
              const SizedBox(width: 6),
              Expanded(child: Text('Stages: ${info.highlights.join(', ')}', style: const TextStyle(fontSize: 13),overflow: TextOverflow.ellipsis,)),
            ])
          ]))
        ]),
      ),
    );
  }
}
