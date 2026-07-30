
import 'package:eng_moustafa_ahmad/app/app_scaffold.dart';
import 'package:eng_moustafa_ahmad/core/widgets/Sider.dart';
import 'package:eng_moustafa_ahmad/features/about/presentation/widgets/Timeline_section.dart';
import 'package:eng_moustafa_ahmad/features/about/presentation/widgets/call_to_action_section.dart';
import 'package:eng_moustafa_ahmad/features/about/presentation/widgets/hero_section.dart';
import 'package:eng_moustafa_ahmad/features/about/presentation/widgets/quick_state_section.dart';
import 'package:eng_moustafa_ahmad/features/about/presentation/widgets/tabs_section.dart';
import 'package:eng_moustafa_ahmad/features/about/presentation/widgets/values_section.dart';
import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  final String heading;
  final String description;
  final List<String> tech;
  final String firstName;
  final String lastName;
  final String email;
  final int age;
  final String address;
  final String resumeUrl;

  const AboutScreen({
    super.key,
    required this.heading,
    required this.description,
    required this.tech,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.age,
    required this.address,
    required this.resumeUrl,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return AppScaffold(
      sideMenu: sider(),
      body: SingleChildScrollView(
        child: Column(
        children: const [
          HeroSection(),
          SizedBox(height: 80),
          QuickStatsSection(),
          SizedBox(height: 80),
          TabsSection(),
          SizedBox(height: 80),
          TimelineSection(),
          SizedBox(height: 80),
          ValuesSection(),
          SizedBox(height: 80),
          CallToActionSection(),
          //SizedBox(height: 80),
        ],
      ),
      ),
    );
  }
}



