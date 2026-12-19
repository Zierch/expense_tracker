// Shared selected month across the Home dashboard and Statistics page.
//
// Both screens filter by a calendar month (and Statistics also steps by week or
// year from the same anchor date). Keeping the anchor in one provider means
// picking a month on Home stays on that month when switching to Statistics, and
// vice versa.

import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Holds the active month/date anchor shared by Home and Statistics.
class SelectedMonthController extends Notifier<DateTime> {
  @override
  DateTime build() => DateTime.now();

  /// Updates the active month/date anchor.
  void select(DateTime date) {
    state = date;
  }
}

final selectedMonthProvider =
    NotifierProvider<SelectedMonthController, DateTime>(
  SelectedMonthController.new,
);
