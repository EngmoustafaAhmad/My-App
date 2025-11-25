import 'package:flutter/material.dart';

class CustomLogoAuth extends StatelessWidget {
  const CustomLogoAuth({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Icon(
                Icons.login,
                size: 40,
                color: Colors.orange,
              ),
    );
  }
}