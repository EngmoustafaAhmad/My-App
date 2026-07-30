import 'package:eng_moustafa_ahmad/core/constants/app_assets.dart';
import 'package:eng_moustafa_ahmad/core/cubit/theme/theme_cubit.dart';
import 'package:eng_moustafa_ahmad/core/cubit/theme/theme_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class Header extends StatelessWidget implements PreferredSizeWidget {

  final bool isTabBar;

  const Header({
    super.key,
    required this.isTabBar,
  });



  @override
  Widget build(BuildContext context) {

    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, state) {


        bool isDark = true;


        if(state is ThemeChangedState){
          isDark = state.isDark;
        }


        return AppBar(

          title: Image.asset(
            isDark
                ? AppAssets.darkLogo
                : AppAssets.lightLogo,

            width: 200,

            fit: BoxFit.contain,
          ),


          actions: [

            TextButton(
              onPressed: () {},
              child: const Text(
                "Home",
              ),
            ),


            TextButton(
              onPressed: () {},
              child: const Text(
                "About",
              ),
            ),


            TextButton(
              onPressed: () {},
              child: const Text(
                "Projects",
              ),
            ),


            TextButton(
              onPressed: () {},
              child: const Text(
                "Contact",
              ),
            ),


            const SizedBox(width: 20),

          ],


          bottom: isTabBar
              ? const TabBar(
                  tabs: [

                    Tab(
                      text: "Code",
                    ),

                    Tab(
                      text: "Preview",
                    ),

                  ],
                )
              : null,


        );
      },
    );

  }



  @override
  Size get preferredSize {

    return Size.fromHeight(
      isTabBar
          ? kToolbarHeight + kTextTabBarHeight
          : kToolbarHeight,
    );

  }

}