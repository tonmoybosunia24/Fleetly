import 'package:get/get.dart';

import '../controller/forgot_password_controller.dart';

/// Registers [ForgotPasswordController] for the forgot password screen.
class ForgotPasswordBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ForgotPasswordController>(() => ForgotPasswordController());
  }
}
