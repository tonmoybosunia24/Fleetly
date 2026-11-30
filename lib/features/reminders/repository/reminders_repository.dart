import 'package:fleetly/core/core.dart';
import 'package:fleetly/core/network/response_data.dart';
import 'package:fleetly/features/garage/model/garage_vehicle.dart';
import 'package:fleetly/features/reminders/model/reminders_reminder.dart';

/// Loads and saves the user's reminders. Returns mock data until the backend exists; then take a `NetworkCaller? networkCaller` like the other repositories and call the reminders endpoints.
class RemindersRepository {
  // Pretends to wait for the server, so the loading skeleton is visible.
  static const Duration _mockDelay = Duration(milliseconds: 700);

  static const List<Vehicle> _vehicles = [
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
    Vehicle(
      id: 'v3',
      name: 'Audi R8 (2021)',
      photo: ImagePath.vehicleToyota,
      plateNumber: 'DHK-METRO-CHA-19-4521',
    ),
  ];

  // Loads all reminders for the user's vehicles and drivers.
  Future<ResponseData<List<Reminder>>> getReminders() async {
    await Future<void>.delayed(_mockDelay);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final items = [
      Reminder(
        id: 'r1',
        type: ReminderType.fitnessCertificate,
        targetName: 'Toyota Corolla',
        expiryDate: today.subtract(const Duration(days: 45)),
      ),
      Reminder(
        id: 'r2',
        type: ReminderType.insurance,
        targetName: 'Audi R8',
        expiryDate: today.subtract(const Duration(days: 28)),
      ),
      Reminder(
        id: 'r3',
        type: ReminderType.taxToken,
        targetName: 'BMW 7 Series',
        expiryDate: today.subtract(const Duration(days: 105)),
      ),
      Reminder(
        id: 'r4',
        type: ReminderType.ait,
        targetName: 'Audi R8',
        expiryDate: today.add(const Duration(days: 8)),
      ),
      Reminder(
        id: 'r5',
        type: ReminderType.routePermit,
        targetName: 'BMW 7 Series',
        expiryDate: today.add(const Duration(days: 15)),
      ),
      Reminder(
        id: 'r6',
        type: ReminderType.drivingLicense,
        targetName: 'Md. Karim Ali',
        expiryDate: today.add(const Duration(days: 24)),
      ),
      Reminder(
        id: 'r7',
        type: ReminderType.registrationRenewal,
        targetName: 'Toyota Corolla',
        expiryDate: today.add(const Duration(days: 120)),
      ),
    ];

    return ResponseData.success(statusCode: 200, data: items);
  }

  // Loads vehicles that can be attached to a new reminder.
  Future<ResponseData<List<Vehicle>>> getVehicles() async {
    return ResponseData.success(statusCode: 200, data: _vehicles);
  }

  // Saves a new reminder and returns it.
  Future<ResponseData<Reminder>> addReminder({
    required Vehicle vehicle,
    required ReminderType type,
    required DateTime expiryDate,
    String? documentName,
    bool remindBeforeExpiry = true,
  }) async {
    final trimmedName = documentName?.trim();
    return ResponseData.success(
      statusCode: 201,
      data: Reminder(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        type: type,
        targetName: vehicle.name,
        expiryDate: expiryDate,
        documentName: (trimmedName == null || trimmedName.isEmpty)
            ? null
            : trimmedName,
        remindBeforeExpiry: remindBeforeExpiry,
      ),
    );
  }
}
