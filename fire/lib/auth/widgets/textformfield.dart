import 'package:flutter/material.dart';

class CustomTextForm extends StatelessWidget {
  const CustomTextForm({super.key, required this.hintext, required this.mycontroller, required this.isPassword});
  final String hintext;
  final bool isPassword;
  final TextEditingController mycontroller;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
              controller: mycontroller,
              obscureText: isPassword,
              decoration: InputDecoration(
                hintText: hintext,
                hintStyle: TextStyle(fontSize: 14),
                contentPadding: EdgeInsets.symmetric(vertical: 2,horizontal: 10),
                fillColor: Colors.grey[200],
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10)
                )
              ),
              
            );
  }
}