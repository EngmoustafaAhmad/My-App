import 'package:flutter/material.dart';
import 'package:open_fashion/core/colors.dart';

class Custometext extends StatelessWidget {
  const Custometext({
    super.key, 
    required this.text,  
    this.size=16,  
    this.color=Appcolors.secondary,  
    this.Weight=FontWeight.normal,
    this.max=1,  
    this.font="TenorSans", 
    this.height=1.3,
    this.spacing=0.9
  });
  final String text;
  final double size;
  final Color color;
  final FontWeight Weight;
  final int max;
  final String font;
  final double height;
  final double spacing;
  @override
  Widget build(BuildContext context) {
    return  Text(
        text,
        maxLines: max,
        style: TextStyle(
         letterSpacing: spacing,
         fontSize: size,
         color: color,
         fontWeight: Weight,
         fontFamily: font,
         height: height,
         overflow: TextOverflow.ellipsis
       ),);
  }


}