import 'package:flutter/material.dart';
import 'package:phaseone/view/multi_image_select.dart';
import 'package:phaseone/view/multi_selection.dart';
import 'package:phaseone/view/toggle_selection.dart';
import 'package:flutter_gap/flutter_gap.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final PageController controller =PageController();
  List<Widget> screens=[
    MultiSelection(),
    ToggleSelection(),
    MultiImageSelect()
  ];
  int selectedIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller:controller ,
        children:screens,
        onPageChanged: (value) {
          setState(() {
            selectedIndex=value;
          });
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 60),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () {
                setState(() {
                  controller.jumpToPage(selectedIndex-1);
                });
              },
              child: Container(
                height: 40,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black),
                  color: Colors.white
                ),child: 
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Icon(Icons.arrow_back,color: Colors.black,),
                ),
              ),
            ),
            Gap(15),
            GestureDetector(
              onTap: () {
                setState(() {
                  controller.jumpToPage(selectedIndex+1);
                });
              },
              child: Container(
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.black
                ),child: 
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    children: [
                      Text("Next Page",style: TextStyle(color: Colors.white,fontWeight: FontWeight.bold),),
                      Gap(10),
                      Icon(Icons.arrow_forward,color: Colors.white,)
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}