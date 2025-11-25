import 'package:flutter/material.dart';

class CustomTextFormadd extends StatelessWidget {
  const CustomTextFormadd({super.key, required this.hintext, required this.mycontroller, required this.isPassword,required this.validator});
  final String hintext;
  final bool isPassword;
  final String? Function(String?)? validator;
  final TextEditingController mycontroller;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
              controller: mycontroller,
              obscureText: isPassword,
              validator: validator,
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