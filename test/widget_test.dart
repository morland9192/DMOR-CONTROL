import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:dmor_control/app.dart';

void main() {
  testWidgets(
    'shows setup screen when Supabase is not configured',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        const DmorControlApp(
          supabaseConfigured: false,
        ),
      );

      await tester.pumpAndSettle();

      expect(find.text('DMOR CONTROL'), findsOneWidget);

      expect(
        find.byKey(const Key('supabase-setup-title')),
        findsOneWidget,
      );
    },
  );
}
