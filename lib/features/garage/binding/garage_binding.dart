import 'package:get/get.dart';

import '../controller/garage_controller.dart';

/// Registers [GarageController] for the garage tab.
class GarageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<GarageController>(() => GarageController());
  }
}
