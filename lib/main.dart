import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'app.dart';

const _supabaseUrl = String.fromEnvironment('SUPABASE_URL');

const _supabasePublishableKey = String.fromEnvironment(
  'SUPABASE_PUBLISHABLE_KEY',
);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  var configured = _supabaseUrl.isNotEmpty &&
      _supabasePublishableKey.isNotEmpty;

  String? configurationError;

  if (configured) {
    try {
      await Supabase.initialize(
        url: _supabaseUrl,
        publishableKey: _supabasePublishableKey,
      );
    } catch (error) {
      configured = false;
      configurationError = error.toString();
    }
  } else {
    configurationError = 'Supabase configuration is missing.';
  }

  runApp(
    DmorControlApp(
      supabaseConfigured: configured,
      configurationError: configurationError,
    ),
  );
}
