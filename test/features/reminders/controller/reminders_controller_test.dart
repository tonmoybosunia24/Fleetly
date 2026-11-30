import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:fleetly/core/core.dart';
import 'package:fleetly/core/network/response_data.dart';
import 'package:fleetly/features/garage/model/garage_vehicle.dart';
import 'package:fleetly/features/reminders/controller/reminders_controller.dart';
import 'package:fleetly/features/reminders/model/reminders_reminder.dart';
import 'package:fleetly/features/reminders/repository/reminders_repository.dart';

/// Fake repository returning deterministic reminders and vehicles for controller tests.
class _FakeRemindersRepository extends RemindersRepository {
  final ResponseData<List<Reminder>> response;

  _FakeRemindersRepository(this.response);

  @override
  Future<ResponseData<List<Reminder>>> getReminders() async => response;

  @override
  Future<ResponseData<List<Vehicle>>> getVehicles() async =>
      ResponseData.success(
        statusCode: 200,
        data: const [
          Vehicle(
            id: 'v1',
            name: 'BMW 7 Series (2018)',
            photo: ImagePath.vehicleBmw,
            plateNumber: 'DHK-METRO-KA-11-2233',
          ),
          Vehicle(
            id: 'v2',
            name: 'Toyota Corolla (2022)',
            photo: ImagePath.vehicleToyota,
            plateNumber: 'DHK-METRO-GA-15-7890',
          ),
        ],
      );
}

/// Tests that [RemindersController] loads, groups, sorts, filters and adds reminders.
void main() {
  setUp(() {
    Get.testMode = true;
  });

  tearDown(() {
    Get.reset();
  });

  test(
    'loads reminders, groups by status, sorts soonest first and filters',
    () async {
      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);

      final fakeItems = [
        Reminder(
          id: '1',
          type: ReminderType.taxToken,
          targetName: 'BMW 7 Series',
          expiryDate: today.subtract(const Duration(days: 5)),
        ),
        Reminder(
          id: '2',
          type: ReminderType.insurance,
          targetName: 'Audi R8',
          expiryDate: today.subtract(const Duration(days: 20)),
        ),
        Reminder(
          id: '3',
          type: ReminderType.ait,
          targetName: 'Audi R8',
          expiryDate: today.add(const Duration(days: 10)),
        ),
        Reminder(
          id: '4',
          type: ReminderType.registrationRenewal,
          targetName: 'Toyota Corolla',
          expiryDate: today.add(const Duration(days: 90)),
        ),
      ];

      Get.put<RemindersRepository>(
        _FakeRemindersRepository(
          ResponseData.success(statusCode: 200, data: fakeItems),
        ),
      );
      final controller = Get.put(RemindersController());
      await Future<void>.delayed(Duration.zero);

      expect(controller.state.value, ViewState.content);

      final overdue = controller.itemsFor(ReminderStatus.overdue);
      expect(overdue.map((item) => item.id).toList(), ['2', '1']);
      expect(controller.itemsFor(ReminderStatus.dueSoon).length, 1);
      expect(controller.itemsFor(ReminderStatus.upcoming).length, 1);

      controller.selectFilter(ReminderFilter.dueSoon);
      expect(controller.itemsFor(ReminderStatus.overdue), isEmpty);
      expect(controller.itemsFor(ReminderStatus.dueSoon).length, 1);
      expect(controller.itemsFor(ReminderStatus.upcoming), isEmpty);
    },
  );

  test('validates, toggles dropdown menu and saves a new reminder', () async {
    Get.put<RemindersRepository>(
      _FakeRemindersRepository(
        ResponseData.success(statusCode: 200, data: const []),
      ),
    );
    final controller = Get.put(RemindersController());
    await Future<void>.delayed(Duration.zero);

    await controller.prepareAddSheet();
    expect(controller.vehicles.length, 2);

    controller.onVehicleMenuOpened();
    expect(controller.isVehicleMenuOpen.value, isTrue);

    expect(await controller.saveReminder(), isFalse);
    expect(controller.formError.value, isNotNull);

    controller.pickVehicle(controller.vehicles.last);
    expect(controller.isVehicleMenuOpen.value, isFalse);
    expect(await controller.saveReminder(), isFalse);
    expect(controller.formError.value, isNotNull);

    controller.selectDocumentType(ReminderType.routePermit);
    controller.documentNameController.text = 'Dhaka Permit';
    controller.setExpiryDate(DateTime.now().add(const Duration(days: 45)));
    controller.toggleRemindMe(false);

    expect(await controller.saveReminder(), isTrue);
    expect(controller.state.value, ViewState.content);
    expect(controller.reminders.length, 1);
    expect(controller.reminders.first.targetName, 'Toyota Corolla (2022)');
    expect(controller.reminders.first.type, ReminderType.routePermit);
    expect(controller.reminders.first.documentName, 'Dhaka Permit');
    expect(controller.reminders.first.remindBeforeExpiry, isFalse);
  });
}
