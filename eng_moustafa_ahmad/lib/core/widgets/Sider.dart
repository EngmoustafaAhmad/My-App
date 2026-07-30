import 'package:eng_moustafa_ahmad/core/cubit/theme/theme_cubit.dart';
import 'package:eng_moustafa_ahmad/core/cubit/theme/theme_state.dart';
import 'package:eng_moustafa_ahmad/features/home/presentation/widgets/custome_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class sider extends StatelessWidget {
  const sider({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
        child: Column(
          children: [

            ListTile(
              leading: const Icon(Icons.home, ),
              title: const CustomeText(text: "Home", ),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.person,),
              title: const CustomeText(text: "About",),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.work, ),
              title: const CustomeText(text: "Projects", ),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.mail, ),
              title: const CustomeText(text: "Contact", ),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.dark_mode, ),
              title: const CustomeText(text: "Dark Mode", ),
              trailing: BlocBuilder<ThemeCubit,ThemeState>(
                builder: (context, state) {
                  final isDark =
                      ThemeCubit.get(context).isDark;
                return Switch(
                  value: isDark,
                  onChanged: (value) {
                    context.read<ThemeCubit>().toggleButtonsTheme();
                  },
                );
                },
              ),
            ),
            ListTile(
              leading: const Icon(Icons.language, ),
              title: const CustomeText(text: "Language", ),
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  builder: (_) => Column(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      ListTile(title: Text("English 🇺🇸")),
                      ListTile(title: Text("Arabic 🇪🇬")),
                    ],
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.download, ),
              title: const CustomeText(text: "Download CV", ),
              onTap: () {
                // open pdf or external link
              },
            ),
            ListTile(
              leading: const Icon(Icons.code, ),
              title: const CustomeText(text: "GitHub", ),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.business, ),
              title: const CustomeText(text: "LinkedIn", ),
              onTap: () {},
            ),
          ],
        ),
      );
  }
}