import 'package:fleetly/core/core.dart';
import 'package:fleetly/core/network/response_data.dart';
import 'package:fleetly/features/expenses/model/expenses_expense.dart';
import 'package:fleetly/features/garage/model/garage_vehicle.dart';
import 'package:fleetly/features/garage/model/garage_vehicle_document.dart';
import 'package:fleetly/features/home/model/home_dashboard.dart';

/// Loads the home tab data. Returns mock data until the backend exists; then take a `NetworkCaller? networkCaller` like the other repositories and call the dashboard endpoint with the same parameters.
class HomeRepository {
  // Pretends to wait for the server, so the loading skeleton is visible.
  static const Duration _mockDelay = Duration(milliseconds: 700);

  static const List<Vehicle> _vehicles = [
    Vehicle(id: 'v1', name: 'BMW 7 Series', photo: ImagePath.vehicleBmw),
    Vehicle(id: 'v2', name: 'Toyota Corolla', photo: ImagePath.vehicleToyota),
    Vehicle(id: 'v3', name: 'Audi R8', photo: ImagePath.vehicleToyota),
  ];

  // Loads the dashboard for every vehicle, or only for [vehicleId] when given.
  Future<ResponseData<HomeDashboard>> getDashboard({String? vehicleId}) async {
    await Future<void>.delayed(_mockDelay);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    bool matches(String id) => vehicleId == null || id == vehicleId;

    final reminders = [
      VehicleDocument(
        type: VehicleDocumentType.fitnessCertificate,
        vehicleId: 'v1',
        expiryDate: today.add(const Duration(days: 120)),
      ),
      VehicleDocument(
        type: VehicleDocumentType.insurance,
        vehicleId: 'v2',
        expiryDate: today.add(const Duration(days: 12)),
      ),
      VehicleDocument(
        type: VehicleDocumentType.taxToken,
        vehicleId: 'v3',
        expiryDate: today.subtract(const Duration(days: 25)),
      ),
    ].where((document) => matches(document.vehicleId)).toList();

    final evening = DateTime(now.year, now.month, now.day, 19, 30);
    final expenses = [
      Expense(
        id: 'e1',
        category: ExpenseCategory.fine,
        vehicleId: 'v2',
        vehicleName: 'Toyota Corolla',
        date: evening,
        amount: -500,
        paymentMethod: PaymentMethod.bank,
      ),
      Expense(
        id: 'e2',
        category: ExpenseCategory.washing,
        vehicleId: 'v1',
        vehicleName: 'BMW 7 Series',
        date: evening,
        amount: -200,
        paymentMethod: PaymentMethod.nagad,
      ),
      Expense(
        id: 'e3',
        category: ExpenseCategory.parking,
        vehicleId: 'v2',
        vehicleName: 'Toyota Corolla',
        date: evening,
        amount: -30,
        paymentMethod: PaymentMethod.bkash,
      ),
      Expense(
        id: 'e4',
        category: ExpenseCategory.others,
        vehicleId: 'v3',
        vehicleName: 'Audi R8',
        date: evening,
        amount: -20,
        paymentMethod: PaymentMethod.cash,
      ),
    ].where((expense) => matches(expense.vehicleId)).toList();

    final month = DateTime(now.year, now.month);
    final overview = switch (vehicleId) {
      null => HomeOverview(
        month: month,
        totalExpenses: 46950,
        changePercent: 8.2,
        trips: 18,
        distanceKm: 1280,
        fuelLiters: 96,
      ),
      'v1' => HomeOverview(
        month: month,
        totalExpenses: 21400,
        changePercent: 4.5,
        trips: 7,
        distanceKm: 540,
        fuelLiters: 41,
      ),
      'v2' => HomeOverview(
        month: month,
        totalExpenses: 15800,
        changePercent: -3.1,
        trips: 8,
        distanceKm: 510,
        fuelLiters: 38,
      ),
      _ => HomeOverview(
        month: month,
        totalExpenses: 9750,
        changePercent: 12.4,
        trips: 3,
        distanceKm: 230,
        fuelLiters: 17,
      ),
    };

    return ResponseData.success(
      statusCode: 200,
      data: HomeDashboard(
        vehicles: _vehicles,
        overview: overview,
        reminders: reminders,
        recentExpenses: expenses,
      ),
    );
  }
}
