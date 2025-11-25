import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_svg/svg.dart';
import 'package:open_fashion/componants/customeText.dart';
import 'package:open_fashion/componants/custome_button.dart';

class CustomDialog extends StatelessWidget {
  const CustomDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
              color: Colors.white,
              height: 420,
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.centerRight,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Icon(CupertinoIcons.clear)),
                    ),
                    Gap(20),
                    Custometext(text: "Payment success".toUpperCase(),color: Colors.black,size: 18,),
                    Gap(20),
                    SvgPicture.asset("assets/svgs/correct.svg",),
                    Gap(10),
                    Custometext(text: "Your Payment was Successful",color: Colors.black),
                    Gap(10),
                    Custometext(text: "Payment ID 1525343",color: Colors.black),
                    Gap(20),
                    SvgPicture.asset("assets/svgs/12.svg",color: Colors.grey,),
                    Gap(20),
                    Custometext(text: "Rat You Parchase",color: Colors.black),
                    Gap(15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.done),
                        Gap(30),
                        Icon(Icons.badge),
                        Gap(30),
                        Icon(Icons.ac_unit)
                      ],
                    ),
                    Gap(10),
                    Row(
                      children: [
                        Expanded(
                          child: CustomeButton(title: "Submit".toUpperCase(), isSvg: false, ontap: () {
                            Navigator.pop(context);
                            Navigator.pop(context);
                            Navigator.pop(context);
                          
                          },),
                        ),
                        Gap(10),
                        Expanded(
                          child: CustomeButton(title: "Cancel".toUpperCase(), isSvg: false, ontap: () {
                            Navigator.pop(context);
                          },),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            );
  }
}