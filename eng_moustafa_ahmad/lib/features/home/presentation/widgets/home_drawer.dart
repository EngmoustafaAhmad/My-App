// import 'package:flutter/material.dart';
// import 'package:flutter/rendering.dart';
// import 'package:eng_moustafa_ahmad/core/constants/app_colors.dart';
// import 'home_drawer_button.dart';
// import 'package:eng_moustafa_ahmad/core/util/globals.dart';

// class HomeDrawer extends StatelessWidget {
//   const HomeDrawer({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Drawer(
//       child: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
//           child: ListView.separated(
//             itemCount: headerItems.length,
//             separatorBuilder: (_, __) => const SizedBox(height: 10),
//             itemBuilder: (context, index) {
//               final item = headerItems[index];

//               if (item.isButton) {
//                 return HomeDrawerButton(item: item);
//               }

//               return ListTile(
//                 title: Text(
//                   item.title,
//                   style: Theme.of(context)
//                       .textTheme
//                       .bodyMedium
//                       ?.copyWith(color: Colors.white),
//                 ),
//               );
//             },
//           ),
//         ),
//       ),
//     );
//   }
// }
