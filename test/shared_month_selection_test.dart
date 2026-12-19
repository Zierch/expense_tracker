// The Home dashboard and the Statistics page share one selected month.
//
// Picking a month on Home must carry over when switching to Statistics, and
// picking a month on Statistics must carry back to Home.

import 'package:expense_tracker/data/database/app_database.dart';
import 'package:expense_tracker/main.dart';
import 'package:expense_tracker/presentation/providers/backup_providers.dart';
import 'package:expense_tracker/presentation/providers/providers.dart';
import 'package:expense_tracker/presentation/providers/update_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:intl/intl.dart';

import 'sqlite_support.dart';

class _NoAutoUpdate extends AppUpdateController {
  @override
  AppUpdateState build() => const UpdateIdle();

  @override
  Future<void> checkOnLaunch() async {}
}

void main() {
  sqliteWidgetTest(
    'month selected on Home carries to Statistics, and back',
    (AppDatabase db, WidgetTester tester) async {
      tester.view.physicalSize = const Size(1000, 2400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(ProviderScope(
        overrides: <Override>[
          databaseProvider.overrideWithValue(db),
          googleAccountProvider.overrideWith(
            (Ref ref) => Stream<GoogleSignInAccount?>.value(null),
          ),
          appUpdateControllerProvider.overrideWith(_NoAutoUpdate.new),
        ],
        child: const ExpenseTrackerApp(),
      ));
      await tester.pumpAndSettle();

      final DateTime now = DateTime.now();
      final String currentLabel = DateFormat('MMMM yyyy').format(now);
      expect(find.text(currentLabel), findsOneWidget);

      // Pick January 2025 on Home.
      await tester.tap(find.text(currentLabel));
      await tester.pumpAndSettle();
      while (find.text('2025').evaluate().isEmpty) {
        await tester.tap(find.byTooltip('Previous year'));
        await tester.pumpAndSettle();
      }
      await tester.tap(find.text('Jan'));
      await tester.pumpAndSettle();

      expect(find.text('January 2025'), findsOneWidget);

      // Switch to Statistics tab: the month must already be January 2025.
      await tester.tap(find.text('Statistics'));
      await tester.pumpAndSettle();
      expect(find.text('January 2025'), findsOneWidget);

      // Pick March 2025 on Statistics.
      await tester.tap(find.text('January 2025'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Mar'));
      await tester.pumpAndSettle();

      expect(find.text('March 2025'), findsOneWidget);

      // Switch back to Home tab: the month must now be March 2025.
      await tester.tap(find.text('Home'));
      await tester.pumpAndSettle();
      expect(find.text('March 2025'), findsOneWidget);
    },
  );
}
