import 'package:flutter/material.dart';

class CustomButtom extends StatelessWidget {
  const CustomButtom({
    super.key,
    required this.text,
    this.onPressed,
    this.bgColor,
    this.textColor,
  });

  final String text;
  final VoidCallback? onPressed;
  final Color? bgColor;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return ElevatedButton(
      style: bgColor != null || textColor != null
          ? ElevatedButton.styleFrom(
              backgroundColor: bgColor,
              foregroundColor: textColor,
            )
          : null, // 👈 VERY IMPORTANT
      onPressed: onPressed,
      child: Text(text),
    );
  }
}
