import 'package:flutter/material.dart';

class CusttomButtonAuth extends StatelessWidget {
  const CusttomButtonAuth({super.key, this.onPressed, required this.title});
  final void Function()? onPressed;
  final String title;
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
              ),
              onPressed: onPressed, 
              child: Text(title),
            );
  }
}