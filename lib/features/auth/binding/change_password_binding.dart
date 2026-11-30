import 'package:get/get.dart';

import '../controller/change_password_controller.dart';

/// Registers [ChangePasswordController] for the change password screen.
class ChangePasswordBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ChangePasswordController>(() => ChangePasswordController());
  }
}
