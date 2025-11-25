// ignore_for_file: dead_code

import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:open_fashion/componants/customeText.dart';

class CustomeButton extends StatelessWidget {
  const CustomeButton({
    super.key, 
    required this.title, 
    required this.isSvg, 
    required this.ontap, 
    this.width = double.infinity,
    this.height = 60,
    this.fontSize = 18,
    this.iconSize = 22,
    this.padding = 20,
  });

  final String title;
  final bool isSvg;
  final void Function()? ontap;

  final double width;     // 👈 تحكم بالعرض
  final double height;    // 👈 تحكم بالارتفاع
  final double fontSize;  // 👈 تحكم بحجم الخط
  final double iconSize;  // 👈 تحكم بحجم الأيقونة
  final double padding;   // 👈 تحكم بالـ padding

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: ontap,
      child: Container(
        padding: EdgeInsets.all(padding),
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: Colors.black,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            isSvg
                ? SvgPicture.asset(
                    "assets/svgs/shopping bag.svg",
                    width: iconSize,
                    height: iconSize,
                  )
                : const SizedBox.shrink(),

            Gap(isSvg ? 10 : 0),

            Custometext(
              text: title,
              size: fontSize,
              spacing: 2,
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
