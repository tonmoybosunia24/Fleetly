import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/reminders/widgets/reminders_date_picker.dart';

/// Pumps a trigger host inside [ScreenUtilInit] and opens [RemindersDatePicker].
Future<void> _pumpHost(
  WidgetTester tester, {
  required DateTime initialDate,
  required ValueChanged<DateTime?> onResult,
}) {
  return tester.pumpWidget(
    ScreenUtilInit(
      designSize: const Size(412, 917),
      builder: (context, _) => MaterialApp(
        theme: ThemeData.light(useMaterial3: true)
            .copyWith(extensions: [AppColorScheme.light]),
        builder: (context, page) {
          AppSizeClass.init(context);
          return page!;
        },
        home: Builder(
          builder: (context) => Scaffold(
            body: Center(
              child: ElevatedButton(
                onPressed: () async {
                  final picked = await RemindersDatePicker.show(
                    context,
                    initialDate: initialDate,
                  );
                  onResult(picked);
                },
                child: const CustomText(text: 'Open'),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

/// Verifies that [RemindersDatePicker] renders the themed third-party calendar and returns dates cleanly.
void main() {
  testWidgets(
    'opens CalendarDatePicker2 dialog and returns picked date on OK',
    (tester) async {
      DateTime? result;
      final initial = DateTime(2026, 6, 15);
      await _pumpHost(
        tester,
        initialDate: initial,
        onResult: (value) => result = value,
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      expect(find.byType(CalendarDatePicker2WithActionButtons), findsOneWidget);

      await tester.tap(find.text('20'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();

      expect(result, DateTime(2026, 6, 20));
    },
  );

  testWidgets('returns null when Cancel is tapped', (tester) async {
    DateTime? result = DateTime(2026, 6, 15);
    await _pumpHost(
      tester,
      initialDate: DateTime(2026, 6, 15),
      onResult: (value) => result = value,
    );

    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    expect(result, isNull);
  });
}
