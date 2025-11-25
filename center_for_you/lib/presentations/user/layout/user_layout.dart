import 'package:center_for_you/data/models/mock_data.dart';
import 'package:center_for_you/presentations/user/screens/courses_screen.dart';
import 'package:center_for_you/presentations/user/screens/home_screen.dart';
import 'package:center_for_you/presentations/user/screens/my_learning_screen.dart';
import 'package:center_for_you/presentations/user/screens/profile_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class UserLayout extends StatefulWidget {
  const UserLayout({super.key});

  @override
  State<UserLayout> createState() => _UserLayoutState();
}

class _UserLayoutState extends State<UserLayout> {
  int _currentIndex = 0;

  late final List<Widget> screens = [
    HomeScreen(
      centerInfo: MockData.centerInfo,
      posts: MockData.posts,
      stages: MockData.stages,
    ),
    const CoursesScreen(),
    const MyLearningScreen(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.deepPurple,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
            if (index == 2 && !AuthService.isLoggedIn) {
              
              Navigator.pushNamed(context, '/login');
              return;
            }
            setState(() => _currentIndex = index);
          },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book_outlined), label: 'Courses'),
          BottomNavigationBarItem(icon: Icon(Icons.school_outlined), label: 'My Learning'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}
class AuthService {
  static User? get currentUser => FirebaseAuth.instance.currentUser;

  static bool get isLoggedIn => currentUser != null;
}