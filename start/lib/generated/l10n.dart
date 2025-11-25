// GENERATED CODE - DO NOT MODIFY BY HAND
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'intl/messages_all.dart';

// **************************************************************************
// Generator: Flutter Intl IDE plugin
// Made by Localizely
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, lines_longer_than_80_chars
// ignore_for_file: join_return_with_assignment, prefer_final_in_for_each
// ignore_for_file: avoid_redundant_argument_values, avoid_escaping_inner_quotes

class S {
  S();

  static S? _current;

  static S get current {
    assert(
      _current != null,
      'No instance of S was loaded. Try to initialize the S delegate before accessing S.current.',
    );
    return _current!;
  }

  static const AppLocalizationDelegate delegate = AppLocalizationDelegate();

  static Future<S> load(Locale locale) {
    final name = (locale.countryCode?.isEmpty ?? false)
        ? locale.languageCode
        : locale.toString();
    final localeName = Intl.canonicalizedLocale(name);
    return initializeMessages(localeName).then((_) {
      Intl.defaultLocale = localeName;
      final instance = S();
      S._current = instance;

      return instance;
    });
  }

  static S of(BuildContext context) {
    final instance = S.maybeOf(context);
    assert(
      instance != null,
      'No instance of S present in the widget tree. Did you add S.delegate in localizationsDelegates?',
    );
    return instance!;
  }

  static S? maybeOf(BuildContext context) {
    return Localizations.of<S>(context, S);
  }

  /// `Moustafa Ahmed`
  String get name {
    return Intl.message(
      'Moustafa Ahmed',
      name: 'name',
      desc: 'The user\'s full name displayed below the avatar',
      args: [],
    );
  }

  /// `Software Engineer`
  String get job_nickname {
    return Intl.message(
      'Software Engineer',
      name: 'job_nickname',
      desc: '',
      args: [],
    );
  }

  /// `Building secure apps`
  String get job_one {
    return Intl.message(
      'Building secure apps',
      name: 'job_one',
      desc: '',
      args: [],
    );
  }

  /// `with Flutter & Web`
  String get job_two {
    return Intl.message(
      'with Flutter & Web',
      name: 'job_two',
      desc: '',
      args: [],
    );
  }

  /// `Explore My Work`
  String get Explore_work {
    return Intl.message(
      'Explore My Work',
      name: 'Explore_work',
      desc: '',
      args: [],
    );
  }

  /// `About Me`
  String get aboutTitle {
    return Intl.message(
      'About Me',
      name: 'aboutTitle',
      desc: 'The title displayed at the top of the About screen',
      args: [],
    );
  }

  /// `I am a software engineer with a passion for building secure and scalable applications. With experience in Flutter and web development, I am dedicated to creating innovative solutions that drive business success.`
  String get aboutDescription {
    return Intl.message(
      'I am a software engineer with a passion for building secure and scalable applications. With experience in Flutter and web development, I am dedicated to creating innovative solutions that drive business success.',
      name: 'aboutDescription',
      desc: 'Paragraph describing the user\'s background and expertise',
      args: [],
    );
  }

  /// `Skills`
  String get skillsTitle {
    return Intl.message(
      'Skills',
      name: 'skillsTitle',
      desc: 'Title for the skills section in the About page',
      args: [],
    );
  }

  /// `Mobile`
  String get skillMobile {
    return Intl.message(
      'Mobile',
      name: 'skillMobile',
      desc: 'Label for the Mobile development skill',
      args: [],
    );
  }

  /// `Web`
  String get skillWeb {
    return Intl.message(
      'Web',
      name: 'skillWeb',
      desc: 'Label for the Web development skill',
      args: [],
    );
  }

  /// `App Security`
  String get skillAppSecurity {
    return Intl.message(
      'App Security',
      name: 'skillAppSecurity',
      desc: 'Label for the App Security skill',
      args: [],
    );
  }

  /// `Soft Skills`
  String get skillSoftSkills {
    return Intl.message(
      'Soft Skills',
      name: 'skillSoftSkills',
      desc: 'Label for the Soft Skills section',
      args: [],
    );
  }

  /// `Certificates`
  String get CertificatesPageTitle {
    return Intl.message(
      'Certificates',
      name: 'CertificatesPageTitle',
      desc: '',
      args: [],
    );
  }

  /// `applications`
  String get CertificatesGridApplication {
    return Intl.message(
      'applications',
      name: 'CertificatesGridApplication',
      desc: '',
      args: [],
    );
  }

  /// `UI/UX`
  String get CertificatesGridUIUX {
    return Intl.message(
      'UI/UX',
      name: 'CertificatesGridUIUX',
      desc: '',
      args: [],
    );
  }

  /// `Security`
  String get CertificatesGridSecurity {
    return Intl.message(
      'Security',
      name: 'CertificatesGridSecurity',
      desc: '',
      args: [],
    );
  }

  // skipped getter for the 'CertificatesGridSoft Skills' key
}

class AppLocalizationDelegate extends LocalizationsDelegate<S> {
  const AppLocalizationDelegate();

  List<Locale> get supportedLocales {
    return const <Locale>[
      Locale.fromSubtags(languageCode: 'en'),
      Locale.fromSubtags(languageCode: 'ar'),
    ];
  }

  @override
  bool isSupported(Locale locale) => _isSupported(locale);
  @override
  Future<S> load(Locale locale) => S.load(locale);
  @override
  bool shouldReload(AppLocalizationDelegate old) => false;

  bool _isSupported(Locale locale) {
    for (var supportedLocale in supportedLocales) {
      if (supportedLocale.languageCode == locale.languageCode) {
        return true;
      }
    }
    return false;
  }
}
