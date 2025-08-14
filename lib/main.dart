import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter28_07_2025/generated/app_localizations.dart';
import 'package:flutter28_07_2025/pages/deleted.dart';

import 'package:flutter28_07_2025/pages/home.dart';
import 'package:flutter28_07_2025/pages/security.dart';
import 'package:flutter28_07_2025/pages/settings.dart';
import 'package:flutter28_07_2025/pages/splash_screen.dart';
import 'package:flutter28_07_2025/preferences/theme_preferences.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.light);
ValueNotifier<Locale> localeNotifier = ValueNotifier(const Locale('ru'));

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  final isDark = await Preferences.getTheme();
  final localeCode = await Preferences.getLocale();
  themeNotifier.value = isDark ? ThemeMode.dark : ThemeMode.light;
  localeNotifier.value = Locale(localeCode);

  runApp(
    ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (_, theme, __) {
        return ValueListenableBuilder<Locale>(
          valueListenable: localeNotifier,
          builder: (_, locale, __) {
            return MaterialApp(
              locale: locale,
              supportedLocales: const [
                Locale('en'),
                Locale('ru'),
                Locale('fr'),
                Locale('tr'),
                Locale('ru', 'KUM'),
              ],
              localizationsDelegates: const [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              theme: ThemeData.light(),
              darkTheme: ThemeData.dark(),
              themeMode: theme,
              initialRoute: '/splash',
              routes: {
                '/splash': (context) => SplashScreen(),
                '/': (context) => Home(),
                '/todo': (context) => Settings(),
                '/security': (context) => Security(),
                '/deleted': (context) => Deleted(),
              },
            );
          },
        );
      },
    ),
  );
}
