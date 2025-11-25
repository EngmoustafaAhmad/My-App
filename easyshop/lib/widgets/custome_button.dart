import 'package:flutter/material.dart';

class CustomeButton extends StatelessWidget {
  const CustomeButton({super.key, required this.name, this.ontap, this.color});
  final String name;
  final void Function()? ontap;
  final Color? color;
  @override
  Widget build(BuildContext context) {
    return InkWell(
            onTap: () {
              Navigator.pushNamedAndRemoveUntil(context, "LoginView", (route) => false,);
            },
             child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.black,
              ),
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Center(child: Text(
                  "Login",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white
                ),
              )),
            ),
          ),
        );
  }
}