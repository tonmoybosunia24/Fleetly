import 'package:fleetly/features/expenses/model/expenses_expense.dart';
import 'package:fleetly/features/garage/model/garage_vehicle.dart';
import 'package:fleetly/features/garage/model/garage_vehicle_document.dart';

/// This month's totals on the home summary card. Params: [month]: the month the totals are for. [totalExpenses]: money spent in Taka. [changePercent]: change against last month, negative when less was spent. [trips]: number of trips. [distanceKm]: distance driven in km. [fuelLiters]: fuel used in liters.
class HomeOverview {
  final DateTime month;
  final num totalExpenses;
  final double changePercent;
  final int trips;
  final num distanceKm;
  final num fuelLiters;

  const HomeOverview({
    required this.month,
    required this.totalExpenses,
    required this.changePercent,
    required this.trips,
    required this.distanceKm,
    required this.fuelLiters,
  });
}

/// Everything the home tab shows, for all vehicles or the one picked in the filter. Params: [vehicles]: the user's vehicles, for the filter. [overview]: this month's totals. [reminders]: documents to renew, soonest first. [recentExpenses]: the latest expenses, newest first.
class HomeDashboard {
  final List<Vehicle> vehicles;
  final HomeOverview overview;
  final List<VehicleDocument> reminders;
  final List<Expense> recentExpenses;

  const HomeDashboard({
    required this.vehicles,
    required this.overview,
    required this.reminders,
    required this.recentExpenses,
  });
}
