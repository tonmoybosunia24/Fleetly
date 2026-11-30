import 'dart:ui' show Locale;

import 'package:get/get.dart';
import 'package:intl/intl.dart';

/// Formats numbers, money and dates for display in the current app language (digits, month names and grouping follow the locale). Call `initializeDateFormatting()` once at startup so month names exist for every language.
class AppFormatters {
  // Private constructor to prevent instantiation
  AppFormatters._();

  // The current app locale as intl expects it, e.g. bn_BD.
  static String get _locale =>
      (Get.locale ?? const Locale('en', 'US')).toString();

  // The Taka sign shown after amounts.
  static const String _currency = '৳';

  // A whole number with grouping, e.g. 1,280.
  static String number(num value) =>
      NumberFormat.decimalPattern(_locale).format(value);

  // A number with at most one decimal, e.g. 8.2.
  static String decimal(num value) =>
      NumberFormat('#,##0.#', _locale).format(value);

  // An amount in Taka, e.g. 46,950৳. Negative amounts keep their minus sign: -500৳.
  static String money(num value) => '${number(value)}$_currency';

  // A day, e.g. 12 Dec, 2026.
  static String date(DateTime value) =>
      DateFormat('dd MMM, y', _locale).format(value);

  // A month, e.g. Oct 2026.
  static String monthYear(DateTime value) =>
      DateFormat('MMM y', _locale).format(value);

  // A time of day, e.g. 07:30 PM.
  static String time(DateTime value) =>
      DateFormat('hh:mm a', _locale).format(value);
}
