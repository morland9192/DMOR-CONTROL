import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'l10n/app_strings.dart';
import 'screens/auth_gate.dart';
import 'screens/setup_screen.dart';
import 'theme/app_theme.dart';

class DmorControlApp extends StatelessWidget {
  const DmorControlApp({
    required this.supabaseConfigured,
    this.configurationError,
    super.key,
  });

  final bool supabaseConfigured;
  final String? configurationError;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DMOR CONTROL',
      debugShowCheckedModeBanner: false,

      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,

      supportedLocales: AppStrings.supportedLocales,

      localizationsDelegates: const [
        AppStringsDelegate(),
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      localeResolutionCallback: (locale, supportedLocales) {
        if (locale != null) {
          for (final supported in supportedLocales) {
            if (supported.languageCode == locale.languageCode) {
              return supported;
            }
          }
        }

        return const Locale('ar');
      },

      home: supabaseConfigured
          ? const AuthGate()
          : SetupScreen(error: configurationError),
    );
  }
}
