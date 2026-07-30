import 'package:eng_moustafa_ahmad/core/constants/app_assets.dart';
import 'package:eng_moustafa_ahmad/core/cubit/theme/theme_cubit.dart';
import 'package:eng_moustafa_ahmad/core/cubit/theme/theme_state.dart';
import 'package:eng_moustafa_ahmad/core/responsive/responsive_builder.dart';
import 'package:eng_moustafa_ahmad/core/widgets/Sider.dart';
import 'package:eng_moustafa_ahmad/core/widgets/footer.dart';
import 'package:eng_moustafa_ahmad/core/widgets/header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';

class AppScaffold extends StatelessWidget {

  final Widget sideMenu;
  final Widget body;


  const AppScaffold({
    super.key,
    required this.sideMenu,
    required this.body,
  });



  @override
  Widget build(BuildContext context) {


    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, state) {


        bool isDark = true;


        if(state is ThemeChangedState){
          isDark = state.isDark;
        }



        return ResponsiveBuilder(

          mobile: Scaffold(

            appBar: AppBar(

              title: Image.asset(

                isDark
                    ? AppAssets.darkLogo
                    : AppAssets.lightLogo,

                width: 120,

                fit: BoxFit.contain,

              ),

            ),


            drawer: sideMenu,


            body: _buildBody(),

          ),



          desktop: Scaffold(

            appBar: Header(
              isTabBar: false,
            ),


            body: _buildBody(),

          ),

        );

      },
    );

  }




  Widget _buildBody() {

    return CustomScrollView(

      slivers: [


        SliverToBoxAdapter(
          child: body,
        ),



        SliverFillRemaining(

          hasScrollBody: false,


          child: Column(

            mainAxisAlignment: MainAxisAlignment.end,


            children: const [

              Gap(60),

              Footer(),

            ],

          ),

        ),


      ],

    );

  }

}