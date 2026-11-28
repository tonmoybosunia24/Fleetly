import 'package:get/get.dart';

import '../controller/rentals_controller.dart';

/// Registers [RentalsController] for the rentals tab.
class RentalsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RentalsController>(() => RentalsController());
  }
}
