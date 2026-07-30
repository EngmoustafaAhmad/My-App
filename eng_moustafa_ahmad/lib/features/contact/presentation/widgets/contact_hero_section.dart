import 'package:flutter/material.dart';

class ContactHeroSection extends StatelessWidget {
  const ContactHeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text("Let's work together",style: Theme.of(context).textTheme.headlineLarge,),
        SizedBox(height: 10,),
        Text("Have a project in mind? I'd love to hear from you.",)
      ],
    );
  }
}