import 'dart:async';

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../l10n/app_strings.dart';
import 'admin_dashboard_screen.dart';
import 'login_screen.dart';

class AuthGate extends StatefulWidget {
  const AuthGate({super.key});

  @override
  State<AuthGate> createState() => _AuthGateState();
}

class _AuthGateState extends State<AuthGate> {
  late final SupabaseClient _client;

  StreamSubscription<AuthState>? _subscription;

  bool _checking = false;
  bool _isAdmin = false;

  String? _verificationError;

  int _verificationGeneration = 0;

  @override
  void initState() {
    super.initState();

    _client = Supabase.instance.client;

    _subscription = _client.auth.onAuthStateChange.listen(
      _onAuthChanged,
    );

    if (_client.auth.currentSession != null) {
      _checking = true;
      _verifyAdministrator();
    }
  }

  void _onAuthChanged(AuthState state) {
    if (!mounted) {
      return;
    }

    if (state.session == null) {
      _verificationGeneration++;

      setState(() {
        _checking = false;
        _isAdmin = false;
        _verificationError = null;
      });

      return;
    }

    setState(() {
      _checking = true;
      _isAdmin = false;
      _verificationError = null;
    });

    _verifyAdministrator();
  }

  Future<void> _verifyAdministrator() async {
    if (!mounted) {
      return;
    }

    final generation = ++_verificationGeneration;
    final userId = _client.auth.currentUser?.id;

    if (userId == null) {
      return;
    }

    if (!_checking) {
      setState(() {
        _checking = true;
      });
    }

    try {
      // Only the server-side function can grant administrator access.
      final result = await _client.rpc('is_admin');

      if (!mounted ||
          generation != _verificationGeneration ||
          _client.auth.currentUser?.id != userId) {
        return;
      }

      setState(() {
        _checking = false;
        _isAdmin = result == true;
        _verificationError = null;
      });
    } catch (_) {
      if (!mounted ||
          generation != _verificationGeneration ||
          _client.auth.currentUser?.id != userId) {
        return;
      }

      setState(() {
        _checking = false;
        _isAdmin = false;
        _verificationError = 'verification_failed';
      });
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = _client.auth.currentUser;

    if (user == null) {
      return const LoginScreen();
    }

    final strings = AppStrings.of(context);

    if (_checking) {
      return Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(),
              const SizedBox(height: 16),
              Text(strings.text('checking')),
            ],
          ),
        ),
      );
    }

    if (_isAdmin) {
      return const AdminDashboardScreen();
    }

    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.lock_outline, size: 52),
                const SizedBox(height: 18),
                Text(
                  _verificationError == null
                      ? strings.text('access_denied')
                      : strings.text('access_error'),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 22),
                FilledButton.tonal(
                  onPressed: () async {
                    await _client.auth.signOut();
                  },
                  child: Text(strings.text('sign_out')),
                ),
                if (_verificationError != null)
                  TextButton(
                    onPressed: _verifyAdministrator,
                    child: Text(strings.text('retry')),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
