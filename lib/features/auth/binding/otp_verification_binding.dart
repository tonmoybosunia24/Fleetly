import 'package:get/get.dart';

import '../controller/otp_verification_controller.dart';

/// Registers [OtpVerificationController] for the OTP verification screen.
class OtpVerificationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OtpVerificationController>(() => OtpVerificationController());
  }
}
