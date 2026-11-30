import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:fleetly/core/utils/app_formatters.dart';

/// Tests that [AppFormatters] formats money, numbers and dates for the current language.
void main() {
  setUpAll(() async {
    await initializeDateFormatting();
  });
  tearDown(() => Get.locale = const Locale('en', 'US'));

  test('formats money with grouping and the Taka sign', () {
    Get.locale = const Locale('en', 'US');
    expect(AppFormatters.money(46950), '46,950৳');
    expect(AppFormatters.money(-500), '-500৳');
  });

  test('formats decimals with at most one digit', () {
    Get.locale = const Locale('en', 'US');
    expect(AppFormatters.decimal(8.2), '8.2');
    expect(AppFormatters.decimal(12), '12');
  });

  test('formats dates, months and times', () {
    Get.locale = const Locale('en', 'US');
    final date = DateTime(2026, 12, 12, 19, 30);
    expect(AppFormatters.date(date), '12 Dec, 2026');
    expect(AppFormatters.monthYear(date), 'Dec 2026');
    expect(AppFormatters.time(date), '07:30 PM');
  });

  test('uses Bengali digits in Bengali', () {
    Get.locale = const Locale('bn', 'BD');
    expect(AppFormatters.money(46950), '৪৬,৯৫০৳');
  });
}
