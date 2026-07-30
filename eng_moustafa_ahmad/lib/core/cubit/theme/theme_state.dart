import 'package:eng_moustafa_ahmad/core/cubit/theme/theme_cubit.dart';


abstract class ThemeState {}


class ThemeInitialState extends ThemeState {}



class ThemeChangedState extends ThemeState {

  final ThemeModeState themeMode;


  ThemeChangedState(
    this.themeMode,
  );


  bool get isDark =>
      themeMode == ThemeModeState.dark;

}