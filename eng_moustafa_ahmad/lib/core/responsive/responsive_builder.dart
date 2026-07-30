import 'package:eng_moustafa_ahmad/core/responsive/breakpoints.dart';
import 'package:flutter/material.dart';

class ResponsiveBuilder extends StatelessWidget {
  final Widget mobile;
  final Widget desktop;

  const ResponsiveBuilder({
    super.key, 
    required this.mobile, 
    required this.desktop
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (_, constraints) {
        if(constraints.maxWidth<Breakpoints.mobile){
          return mobile;
        }else{
          return desktop;
        }
      },
    );
  }
}