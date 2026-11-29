import 'package:get/get.dart';

import '../controller/welcome_controller.dart';

/// Registers [WelcomeController] for the welcome screen.
class WelcomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<WelcomeController>(() => WelcomeController());
  }
}
