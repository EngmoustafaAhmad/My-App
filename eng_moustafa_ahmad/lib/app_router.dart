// import 'package:eng_moustafa_ahmad/features/about/presentation/about_screen.dart';
// import 'package:eng_moustafa_ahmad/features/contact/presentation/contact_screen.dart';
// import 'package:eng_moustafa_ahmad/features/hire/presentation/hire_screen.dart';
// import 'package:eng_moustafa_ahmad/features/home/presentation/home_screen.dart';
// import 'package:eng_moustafa_ahmad/features/projects/domain/entities/project_entity.dart';
// import 'package:eng_moustafa_ahmad/features/projects/presentation/projects_screen.dart';
// import 'package:flutter/material.dart';

// class AppRouter {
//   final ProjectEntity project;

//   AppRouter({required this.project});

//   Route? generateRoute(RouteSettings settings){
//     switch(settings.name){
//       case HomeScreen:
//         return MaterialPageRoute(builder: (_)=>HomeScreen());
//       case AboutScreen:
//         return MaterialPageRoute(builder: (_)=>AboutScreen());
//       case ProjectsScreen:
//         final project=settings.arguments as ProjectEntity;
//         return MaterialPageRoute(builder: (_)=>ProjectsScreen());
//       case ContactScreen:
//         return MaterialPageRoute(builder: (_)=>ContactScreen());
//       case HireScreen:
//         return MaterialPageRoute(builder: (_)=>HireScreen());

//     }
//     return null;
//   }
// }