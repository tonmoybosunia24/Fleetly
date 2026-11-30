import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:fleetly/routes/app_routes.dart';

/// Manages the register screen state: the form fields and their validation, password visibility, the terms agreement and signing up.
class RegisterController extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  // TextEditingControllers for the input fields.
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();

  // Visibility of each password field.
  final RxBool isPasswordHidden = true.obs;
  final RxBool isConfirmPasswordHidden = true.obs;

  // Whether the user accepted the Terms & Privacy Policy, and whether to flag it after a sign-up attempt without it.
  final RxBool agreedToTerms = false.obs;
  final RxBool showTermsError = false.obs;

  // Errors stay hidden until the first sign-up attempt, then update as the user types.
  final Rx<AutovalidateMode> autovalidateMode = AutovalidateMode.disabled.obs;

  void togglePasswordVisibility() => isPasswordHidden.toggle();

  void toggleConfirmPasswordVisibility() => isConfirmPasswordHidden.toggle();

  // Toggles the terms agreement and clears its error once accepted.
  void toggleTerms() {
    agreedToTerms.toggle();
    if (agreedToTerms.value) showTermsError.value = false;
  }

  // Only pops when there's a previous route.
  void goBack() {
    if (Get.key.currentState?.canPop() ?? false) Get.back();
  }

  // Validates the form and the terms agreement, then opens the main screen. Replace the navigation with the register API call once a backend is connected.
  void signUp() {
    autovalidateMode.value = AutovalidateMode.onUserInteraction;
    final isFormValid = formKey.currentState?.validate() ?? false;
    showTermsError.value = !agreedToTerms.value;
    if (!isFormValid || !agreedToTerms.value) return;
    Get.offAllNamed(AppRoutes.main);
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
