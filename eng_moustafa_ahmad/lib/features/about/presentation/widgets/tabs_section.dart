import 'dart:async';

import 'package:eng_moustafa_ahmad/features/about/presentation/widgets/ai_tab.dart';
import 'package:eng_moustafa_ahmad/features/about/presentation/widgets/basics_tab.dart';
import 'package:eng_moustafa_ahmad/features/about/presentation/widgets/mobile_tab.dart';
import 'package:flutter/material.dart';

class TabsSection extends StatefulWidget {
  const TabsSection({super.key});

  @override
  State<TabsSection> createState() => _TabsSectionState();
}

class _TabsSectionState extends State<TabsSection> with SingleTickerProviderStateMixin{
  
  late TabController controller;
  Timer? _timer;

  @override
  void initState() {

    controller = TabController(length: 3, vsync: this);

    _timer = Timer.periodic(Duration(seconds: 5),(timer) {
      int nextIndex = controller.index +1;

      if(nextIndex >= controller.length){
        nextIndex=0;
      }
      controller.animateTo(nextIndex);

    },
 );
    super.initState();
  }

  void dispose(){
    _timer?.cancel();
    controller.dispose();
    super.dispose();
  }

@override
Widget build(BuildContext context) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 100),
    child: Container(
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// Tabs Header Container
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.grey.withOpacity(0.08),
              borderRadius: BorderRadius.circular(5),
            ),
            child: TabBar(
              controller: controller,
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              indicator: BoxDecoration(
                color: Colors.deepPurple.shade300,
                borderRadius: BorderRadius.circular(10),
              ),
              labelColor: Colors.white,
              unselectedLabelColor: Colors.grey,
              dividerColor: Colors.transparent,
              tabs: const [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.0),
                  child: Tab(text: "Basics"),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12.0),
                  child: Tab(text: "Mobile"),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.0),
                  child: Tab(text: "AI"),
                ),
              ],
            ),
          ),

          const SizedBox(height: 40),

          /// Tab Content
          SizedBox(
            height: 500,
            child: TabBarView(
              controller: controller,
              children: const [
                BasicsTab(),
                MobileTab(),
                AiTab(),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
}