import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../l10n/app_strings.dart';
import '../theme/app_theme.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  static const _modules = <(String, IconData)>[
    ('messages', Icons.forum_outlined),
    ('media', Icons.perm_media_outlined),
    ('content', Icons.dashboard_customize_outlined),
    ('memories', Icons.photo_library_outlined),
    ('surprises', Icons.card_giftcard_outlined),
    ('website', Icons.language_outlined),
    ('app', Icons.phone_android_outlined),
    ('notifications', Icons.notifications_none),
    ('music_video', Icons.play_circle_outline),
    ('calendar', Icons.calendar_month_outlined),
    ('analytics', Icons.query_stats_outlined),
    ('security', Icons.shield_outlined),
    ('settings', Icons.settings_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings.of(context);
    final userEmail = Supabase.instance.client.auth.currentUser?.email ?? '';
    return Scaffold(
      appBar: AppBar(
        title: const Text('DMOR CONTROL', style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 0.7)),
        actions: [
          IconButton(
            tooltip: strings.text('sign_out'),
            onPressed: () => Supabase.instance.client.auth.signOut(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 12, 18, 28),
          children: [
            Text(strings.text('dashboard'), style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800)),
            const SizedBox(height: 5),
            Text(strings.text('subtitle'), style: Theme.of(context).textTheme.bodyMedium),
            if (userEmail.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(userEmail, style: Theme.of(context).textTheme.labelMedium),
            ],
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Icon(Icons.verified_user_outlined, color: AppTheme.emerald),
                  const SizedBox(width: 12),
                  Expanded(child: Text(strings.text('modules_note'))),
                ]),
              ),
            ),
            const SizedBox(height: 18),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _modules.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.45,
              ),
              itemBuilder: (context, index) {
                final module = _modules[index];
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      Icon(module.$2, color: AppTheme.emerald, size: 25),
                      Text(strings.text(module.$1), style: const TextStyle(fontWeight: FontWeight.w700)),
                      Text(strings.text('pending'), style: Theme.of(context).textTheme.labelSmall),
                    ]),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
