import 'package:flutter_test/flutter_test.dart';
import 'package:fleetly/features/reminders/model/reminders_reminder.dart';

/// Tests how [Reminder] parses JSON and maps expiry dates to status groups.
void main() {
  final today = DateTime(2026, 11, 30);

  Reminder reminderOn(DateTime date) => Reminder(
    id: 'r1',
    type: ReminderType.insurance,
    targetName: 'Audi R8',
    expiryDate: date,
  );

  test('returns overdue when expiry date is before today', () {
    expect(
      reminderOn(DateTime(2026, 11, 29)).statusOn(today),
      ReminderStatus.overdue,
    );
  });

  test('returns dueSoon when expiry date is within 30 days', () {
    expect(
      reminderOn(DateTime(2026, 12, 20)).statusOn(today),
      ReminderStatus.dueSoon,
    );
  });

  test('returns upcoming when expiry date is more than 30 days away', () {
    expect(
      reminderOn(DateTime(2027, 3, 14)).statusOn(today),
      ReminderStatus.upcoming,
    );
  });

  test('parses Reminder from JSON with safe fallback values', () {
    final parsed = Reminder.fromJson({
      'id': 42,
      'type': 'routePermit',
      'target_name': 'BMW 7 Series',
      'expiry_date': '2026-12-15',
    });

    expect(parsed.id, '42');
    expect(parsed.type, ReminderType.routePermit);
    expect(parsed.targetName, 'BMW 7 Series');
    expect(parsed.expiryDate, DateTime(2026, 12, 15));
  });
}
