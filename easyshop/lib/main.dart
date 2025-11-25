import 'package:easyshop/view/home_view.dart';
import 'package:easyshop/view/login_view.dart';
import 'package:easyshop/view/signup_view.dart';
import 'package:easyshop/view/welcome_view.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        "LoginView":(context)=>LoginView(),
        "SignupView":(context)=>SignupView(),
        "HomeView":(context)=>HomeView()
      }
      ,
      debugShowCheckedModeBanner: false,
      home: WelcomeView(),
    );
  }
}
