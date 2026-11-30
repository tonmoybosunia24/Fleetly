import 'package:get/get.dart';

import '../controller/register_controller.dart';

/// Registers [RegisterController] for the register screen.
class RegisterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<RegisterController>(() => RegisterController());
  }
}
