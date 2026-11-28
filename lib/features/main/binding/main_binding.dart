import 'package:get/get.dart';
import 'package:fleetly/features/garage/binding/garage_binding.dart';
import 'package:fleetly/features/home/binding/home_binding.dart';
import 'package:fleetly/features/settings/binding/settings_binding.dart';
import 'package:fleetly/features/rentals/binding/rentals_binding.dart';
import 'package:fleetly/features/reports/binding/reports_binding.dart';

import '../controller/main_controller.dart';

/// Registers [MainController] and the controllers of every tab shown inside the main screen.
class MainBinding extends Bindings {
  @override
  void dependencies() {
    // Register MainController as a lazy-loaded dependency using GetX
    Get.lazyPut<MainController>(() => MainController());

    // The tabs live inside the main screen, so their controllers are registered here too
    HomeBinding().dependencies();
    GarageBinding().dependencies();
    RentalsBinding().dependencies();
    ReportsBinding().dependencies();
    SettingsBinding().dependencies();
  }
}
