import 'package:flutter/material.dart';

enum TextType{
  large,
  medium,
  small,
}

class CustomeText extends StatelessWidget {
  const CustomeText({super.key, this.text, this.weight, this.color, this.type = TextType.small,});
  final String? text;
  final TextType? type;
  final FontWeight? weight;
  final Color? color;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    TextStyle? baseStyle;

    switch(type){
      case TextType.large:
        baseStyle = theme.textTheme.headlineLarge;
        break;
      case TextType.medium:
        baseStyle = theme.textTheme.headlineMedium;
        break;
      case TextType.small:
        baseStyle = theme.textTheme.headlineSmall;
      case null:
        throw UnimplementedError("Un implemented Error");
    }

    return Text(
      "$text",
      style: baseStyle?.copyWith(
        fontWeight: weight,
        color: color
      ),
    );

  }
}