import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/svg.dart';
import 'package:open_fashion/componants/customeText.dart';

class Header extends StatelessWidget {
  const Header({super.key, required this.title,  this.size=25,  this.spacing=8});
  final String title;
  final double size;
  final double spacing;
  @override
  Widget build(BuildContext context) {
    return Column(
        children: [
          Gap(20),
          Center(child: Custometext(
            text: title.toUpperCase(),
            color: Colors.black,
            size: size,
            spacing: spacing
          ,)),
          Gap(10),
          SvgPicture.asset(
            "assets/svgs/12.svg",
            colorFilter: ColorFilter.mode(
              Colors.black, 
              BlendMode.srcIn
            ),
          ),
          Gap(10),
        ],
      );
  }
}