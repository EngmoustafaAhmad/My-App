import 'package:flutter/material.dart';

class SocialLinksSection extends StatelessWidget {
  const SocialLinksSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(onPressed: (){}, icon:Icon(Icons.code) ),
        IconButton(onPressed: (){}, icon:Icon(Icons.business)),
        IconButton(onPressed: (){}, icon:Icon(Icons.email) ),
      ],
    );
  }
}