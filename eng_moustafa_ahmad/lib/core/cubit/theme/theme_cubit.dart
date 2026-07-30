import 'package:eng_moustafa_ahmad/core/services/local_storage_service.dart';
import 'package:eng_moustafa_ahmad/core/cubit/theme/theme_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


enum ThemeModeState {
  light,
  dark,
  system
}


class ThemeCubit extends Cubit<ThemeState> {

  ThemeCubit() : super(ThemeInitialState()) {
    _loadTheme();
  }


  static ThemeCubit get(context) =>
      BlocProvider.of<ThemeCubit>(context);



  ThemeModeState currentTheme = ThemeModeState.dark;



  bool get isDark =>
      currentTheme == ThemeModeState.dark;



  // Change between light and dark

void toggleButtonsTheme(){

  if(currentTheme == ThemeModeState.dark){

    currentTheme = ThemeModeState.light;

  }else{

    currentTheme = ThemeModeState.dark;

  }


  CacheHelper.saveData(
    key: CacheHelperKey.themeMode,
    value: currentTheme.name,
  );


  emit(
    ThemeChangedState(
      currentTheme,
    ),
  );

}


  // Get Flutter ThemeMode
  ThemeMode getTheme(){

    switch(currentTheme){

      case ThemeModeState.light:
        return ThemeMode.light;


      case ThemeModeState.dark:
        return ThemeMode.dark;


      case ThemeModeState.system:
        return ThemeMode.system;

    }

  }




  // Load saved theme
  Future<void> _loadTheme() async {


    String? savedTheme =
        await CacheHelper.getData(
          key: CacheHelperKey.themeMode,
        );


    if(savedTheme != null){

      currentTheme =
          ThemeModeState.values.firstWhere(
            (element) =>
                element.name == savedTheme,

            orElse: () =>
                ThemeModeState.system,
          );

    }


    emit(
      ThemeChangedState(currentTheme),
    );

  }


}