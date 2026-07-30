import 'package:eng_moustafa_ahmad/app/app_scaffold.dart';
import 'package:eng_moustafa_ahmad/core/widgets/Sider.dart';
import 'package:eng_moustafa_ahmad/core/widgets/header.dart';
import 'package:eng_moustafa_ahmad/features/contact/presentation/widgets/contact_form_section.dart';
import 'package:eng_moustafa_ahmad/features/contact/presentation/widgets/contact_hero_section.dart';
import 'package:eng_moustafa_ahmad/features/contact/presentation/widgets/contact_info_section.dart';
import 'package:eng_moustafa_ahmad/features/contact/presentation/widgets/social_links_section.dart';
import 'package:eng_moustafa_ahmad/features/home/presentation/widgets/custome_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gap/flutter_gap.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});
//https://drive.google.com/file/d/1l_XfJbARCgoEKyYBjVEPkt-0lpV53q2n/view?usp=sharing
  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      sideMenu: sider(),
      body: 
       SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40.0),
          child: Column(
            children: [
              ContactHeroSection(),
              Gap(10),
              ContactInfoSection(),
              Gap(20),
              ContactFormSection(),
              Gap(20),
              SocialLinksSection()
            ],
          ),
        ),
      ),
    );
  }
}