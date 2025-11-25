import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'package:start/generated/l10n.dart';
import 'package:start/theme/light_theme.dart';
import 'package:start/theme/dark_theme.dart';
import 'package:start/theme/theme_provider.dart';
import 'package:start/layout/home_screen.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => TranslateProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

bool localLanguage=false;
class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return MaterialApp(
      locale:Provider.of<TranslateProvider>(context).appLocale,
       localizationsDelegates: const [
        S.delegate, // من intl_utils
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: S.delegate.supportedLocales,
      debugShowCheckedModeBanner: false,
      themeMode: themeProvider.themeMode,
      theme: lightTheme,
      darkTheme: darkTheme,
      home: const HomeScreen(),
    );
  }
}
class TranslateProvider extends ChangeNotifier {
  Locale _appLocale = const Locale('ar');

  Locale get appLocale => _appLocale;

  void toggleLanguage() {
    if (_appLocale.languageCode == 'ar') {
      _appLocale = const Locale('en');
    } else {
      _appLocale = const Locale('ar');
    }
    notifyListeners();
  }
  bool get isArabic => _appLocale.languageCode == 'ar';
}