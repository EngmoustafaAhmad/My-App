// import 'package:flutter/material.dart';
// import 'package:flutter/rendering.dart';
// import 'package:eng_moustafa_ahmad/core/constants/app_colors.dart';

// class HomeDrawerButton extends StatelessWidget {
//   final dynamic item;

//   const HomeDrawerButton({super.key, required this.item});

//   @override
//   Widget build(BuildContext context) {
//     return MouseRegion(
//       cursor: SystemMouseCursors.click,
//       child: DecoratedBox(
//         decoration: BoxDecoration(
//           color: kDangerColor,
//           borderRadius: BorderRadius.circular(8),
//         ),
//         child: TextButton(
//           onPressed: item.onTap,
//           style: TextButton.styleFrom(
//             padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
//             shape: RoundedRectangleBorder(
//               borderRadius: BorderRadius.circular(8),
//             ),
//           ),
//           child: Text(
//             item.title,
//             style: Theme.of(context).textTheme.labelLarge?.copyWith(
//                   color: Colors.white,
//                   fontWeight: FontWeight.bold,
//                 ),
//           ),
//         ),
//       ),
//     );
//   }
// }
