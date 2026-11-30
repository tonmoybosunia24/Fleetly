import 'package:flutter_test/flutter_test.dart';
import 'package:fleetly/features/garage/model/garage_vehicle_document.dart';

/// Tests how [VehicleDocument] turns its expiry date into a status.
void main() {
  final today = DateTime(2026, 11, 29);

  VehicleDocument expiringOn(DateTime date) => VehicleDocument(
    type: VehicleDocumentType.insurance,
    vehicleId: 'v1',
    expiryDate: date,
  );

  test('is valid when expiry is more than 30 days away', () {
    expect(
      expiringOn(DateTime(2027, 3, 1)).statusOn(today),
      VehicleDocumentStatus.valid,
    );
  });

  test('expires soon within 30 days', () {
    expect(
      expiringOn(DateTime(2026, 12, 20)).statusOn(today),
      VehicleDocumentStatus.expiresSoon,
    );
  });

  test('is expired once the date has passed', () {
    expect(
      expiringOn(DateTime(2026, 11, 1)).statusOn(today),
      VehicleDocumentStatus.expired,
    );
  });
}
