import 'package:get/get.dart';

import '../controller/home_controller.dart';

/// Registers [HomeController] for the home tab.
class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() => HomeController());
  }
}
