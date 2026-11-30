import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:fleetly/routes/app_routes.dart';

/// Manages the forgot password screen: the email field, its validation and sending the one-time code.
class ForgotPasswordController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();

  // Errors stay hidden until the first attempt, then update as the user types.
  final Rx<AutovalidateMode> autovalidateMode = AutovalidateMode.disabled.obs;

  // Only pops when there's a previous route.
  void goBack() {
    if (Get.key.currentState?.canPop() ?? false) Get.back();
  }

  // Validates the email and opens the code screen with it. Call the send-code API through a repository here once the backend is ready.
  void sendOtp() {
    autovalidateMode.value = AutovalidateMode.onUserInteraction;
    if (!(formKey.currentState?.validate() ?? false)) return;
    Get.toNamed(
      AppRoutes.otpVerification,
      arguments: emailController.text.trim(),
    );
  }

  @override
  void onClose() {
    emailController.dispose();
    super.onClose();
  }
}
