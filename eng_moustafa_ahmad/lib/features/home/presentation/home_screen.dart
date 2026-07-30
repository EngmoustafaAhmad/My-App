import 'package:eng_moustafa_ahmad/app/app_scaffold.dart';
import 'package:eng_moustafa_ahmad/core/constants/app_assets.dart';
import 'package:eng_moustafa_ahmad/core/widgets/Sider.dart';
import 'package:eng_moustafa_ahmad/core/widgets/custom_buttom.dart';
import 'package:eng_moustafa_ahmad/features/home/presentation/widgets/custome_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      sideMenu: sider(),
      body: 
       SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children:  [
              Gap(50),
              Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomeText(text: "software engineer".toUpperCase(),type: TextType.small,color: Colors.deepPurple,weight: FontWeight.bold,),
                      Gap(14),
                      CustomeText(text: "moustafa".toUpperCase(),type: TextType.large,),
                      CustomeText(text: "ahmed moustafa".toUpperCase(),type: TextType.large),
                      Gap(14),
                      CustomeText(text: "Application Developer , based in Flutter ",type: TextType.small,color: Colors.grey,),
                      CustomeText(text: "Need a full custome app ?",type: TextType.small,color: Colors.grey,),
                      Gap(18),
                      Row(
                        children:[
                          CustomButtom(text: "get started".toUpperCase(), bgColor: Colors.deepPurple, textColor: Colors.white,onPressed: () => Navigator.of(context).pushReplacement(HomeScreen() as Route<Object?>),),
                          Gap(10),
                          CustomButtom(text: "Follow".toUpperCase(), bgColor: Colors.deepPurple, textColor: Colors.white,onPressed: () => Navigator.of(context).pushReplacement(HomeScreen() as Route<Object?>),),
                        ]
                      )
                      ],
                  ),
                  Gap(100),
                  SizedBox(
                    child: Image.asset(AppAssets.profilePhoto,fit: BoxFit.contain,),
                  )
                ],
              ),
              Gap(600)
            ],
          ),
        ),
      ),
    );
  }
}
