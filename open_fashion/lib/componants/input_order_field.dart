import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:open_fashion/componants/customeText.dart';

class InputOrderField extends StatelessWidget {
  const InputOrderField({
    super.key,
    required this.text,
    required this.icon, 
    required this.isFree,
  });
  final bool isFree;
  final String text;
  final IconData icon; // ✅ خليه IconData بدل Icon

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        children: [
          Custometext(
            text: text, // ✅ استخدم المتغير مش النص
            color: Colors.black,
            size: 17,
          ),
          const Spacer(),
          isFree?Custometext(text: "FREE",color: Colors.black,size: 15,)
          :SizedBox.shrink(),
          Gap(15),
          Icon(
            icon, // ✅ استخدم الـ IconData هنا
          ),
        ],
      ),
    );
  }
}
