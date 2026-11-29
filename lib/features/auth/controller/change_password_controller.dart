import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:fleetly/routes/app_routes.dart';

/// Manages the change password screen at the end of the forgot password flow: the new password, its confirmation and saving it. Receives the account's email as the route argument.
class ChangePasswordController extends GetxController {
  // The email of the account whose password is reset, needed by the reset API call.
  final String email = Get.arguments as String? ?? '';

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  // Visibility of each password field.
  final RxBool isNewPasswordHidden = true.obs;
  final RxBool isConfirmPasswordHidden = true.obs;

  // Errors stay hidden until the first attempt, then update as the user types.
  final Rx<AutovalidateMode> autovalidateMode = AutovalidateMode.disabled.obs;

  void toggleNewPasswordVisibility() => isNewPasswordHidden.toggle();

  void toggleConfirmPasswordVisibility() => isConfirmPasswordHidden.toggle();

  // Only pops when there's a previous route.
  void goBack() {
    if (Get.key.currentState?.canPop() ?? false) Get.back();
  }

  // Validates both fields and returns to login. Call the reset password API through a repository here once the backend is ready.
  void submit() {
    autovalidateMode.value = AutovalidateMode.onUserInteraction;
    if (!(formKey.currentState?.validate() ?? false)) return;
    Get.offAllNamed(AppRoutes.login);
  }

  @override
  void onClose() {
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
