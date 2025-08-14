import 'package:flutter/material.dart';
import 'package:flutter28_07_2025/generated/app_localizations.dart';
import 'package:flutter28_07_2025/preferences/theme_preferences.dart';
import '../main.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  bool isDarkMode = themeNotifier.value == ThemeMode.dark;
  String selectedLanguageCode = localeNotifier.value.languageCode;

  void _changeLanguage(String? code) {
    if (code == null) return;

    setState(() {
      selectedLanguageCode = code;
      if (code == 'kum') {
        localeNotifier.value = const Locale('ru', 'KUM');
      } else {
        localeNotifier.value = Locale(code);
      }
      if (code == 'kum') {
        Preferences.saveLocale('ru_KUM');
      } else {
        Preferences.saveLocale(code);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final loc = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(loc.settings),
        centerTitle: true,
        backgroundColor: Colors.amberAccent[400],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: SwitchListTile(
                    title: Text(loc.darkTheme),
                    value: isDarkMode,
                    onChanged: (value) {
                      setState(() {
                        isDarkMode = value;
                        themeNotifier.value =
                            isDarkMode ? ThemeMode.dark : ThemeMode.light;
                        Preferences.saveTheme(isDarkMode);
                      });
                    },
                    activeColor: Colors.white,
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            ListTile(
              title: Text('Язык / Language'),
              trailing: DropdownButton<String>(
                value: selectedLanguageCode,
                onChanged: _changeLanguage,
                items: const [
                  DropdownMenuItem(value: 'ru', child: Text('Русский')),
                  DropdownMenuItem(value: 'en', child: Text('English')),
                  DropdownMenuItem(value: 'fr', child: Text('Français')),
                  DropdownMenuItem(value: 'tr', child: Text('Türkçe')),
                  DropdownMenuItem(value: 'kum', child: Text('Къумукъ тил')),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Switch(
//               value: isDarkMode,
//               onChanged: (value) {
//                 setState(() {
//                   isDarkMode = value;
//                   themeNotifier.value =
//                       isDarkMode ? ThemeMode.dark : ThemeMode.light;
//                 });
//               },
//               activeColor: Colors.white,
//             ),

 // ListTile(
            //   leading: Icon(Icons.star_rate),
            //   title: Text('Оценить приложение'),
            //   onTap: () async {
            //     final url = Uri.parse('https://play.google.com/store/apps');
            //     if (await canLaunchUrl(url)) {
            //       await launchUrl(url, mode: LaunchMode.externalApplication);
            //     } else {
            //       ScaffoldMessenger.of(context).showSnackBar(
            //         SnackBar(content: Text('Не удалось открыть ссылку')),
            //       );
            //     }
            //   },
            // ),
