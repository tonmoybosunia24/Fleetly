import 'package:get/get.dart';
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/garage/model/garage_vehicle.dart';
import 'package:fleetly/features/home/model/home_dashboard.dart';
import 'package:fleetly/features/home/repository/home_repository.dart';

/// Holds the state and logic of the home tab: this month's overview, quick actions, upcoming reminders and recent expenses, for all vehicles or the one picked in the vehicle filter.
class HomeController extends GetxController with ViewStateMixin {
  final HomeRepository _repository = Get.find<HomeRepository>();
  final Rxn<HomeDashboard> dashboard = Rxn<HomeDashboard>();
  final Rxn<Vehicle> selectedVehicle = Rxn<Vehicle>();
  final RxBool isVehicleMenuOpen = false.obs;

  // Loads the dashboard for the selected vehicle. ViewStateMixin calls it on init; retry, pull-to-refresh and the vehicle filter call it too.
  @override
  Future<void> fetchData() async {
    final response = await runLoad(
      () => _repository.getDashboard(vehicleId: selectedVehicle.value?.id),
    );
    if (response == null) return;

    if (response.isSuccess) dashboard.value = response.data;
    showResult(
      isSuccess: response.isSuccess,
      isEmpty: dashboard.value == null,
      error: response.errorMessage,
      isOffline: response.error?.isNoInternet ?? false,
    );
  }

  // Shows the dashboard of [vehicle], or of all vehicles when null.
  void selectVehicle(Vehicle? vehicle) {
    isVehicleMenuOpen.value = false;
    if (vehicle?.id == selectedVehicle.value?.id) return;
    selectedVehicle.value = vehicle;
    fetchData();
  }

  void onVehicleMenuOpened() => isVehicleMenuOpen.value = true;

  void onVehicleMenuClosed() => isVehicleMenuOpen.value = false;
}
