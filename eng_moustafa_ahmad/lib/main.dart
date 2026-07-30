import 'package:eng_moustafa_ahmad/app/app_providers.dart';
import 'package:eng_moustafa_ahmad/core/theme/app_theme.dart';
import 'package:eng_moustafa_ahmad/core/cubit/theme/theme_cubit.dart';
import 'package:eng_moustafa_ahmad/core/cubit/theme/theme_state.dart';
import 'package:eng_moustafa_ahmad/features/home/presentation/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(AppProviders(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ThemeCubit,ThemeState>(
      builder: (context, state) {
        return MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: ThemeCubit.get(context).getTheme(),
        home:  HomeScreen(),
      );
      },
    );
  }
}