import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/auth/controller/change_password_controller.dart';
import 'package:fleetly/features/auth/widgets/auth_form_layout.dart';
import 'package:fleetly/features/auth/widgets/auth_header.dart';
import 'package:fleetly/features/auth/widgets/auth_password_toggle.dart';

/// The last step of resetting a password: enter and confirm the new password.
class ChangePasswordScreen extends GetView<ChangePasswordController> {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Form(
        key: controller.formKey,
        autovalidateMode: controller.autovalidateMode.value,
        child: AuthFormLayout(
          onBack: controller.goBack,
          children: [
            // Title
            AuthHeader(
              title: AppStrings.changePasswordTitle.tr,
              subtitle: AppStrings.changePasswordSubtitle.tr,
            ),
            SizedBox(height: getHeight(AppDimensions.space20)),

            // New password
            Obx(
              () => CustomTextField(
                controller: controller.newPasswordController,
                hintText: AppStrings.changePasswordNewHint.tr,
                isPassword: controller.isNewPasswordHidden.value,
                validator: AppValidators.passwordValidator,
                prefixIcon: IconPath.lock,
                suffixIcon: AuthPasswordToggle(
                  isHidden: controller.isNewPasswordHidden.value,
                  onTap: controller.toggleNewPasswordVisibility,
                ),
              ),
            ),
            SizedBox(height: getHeight(AppDimensions.space20)),

            // Confirm new password
            Obx(
              () => CustomTextField(
                controller: controller.confirmPasswordController,
                hintText: AppStrings.changePasswordConfirmHint.tr,
                isPassword: controller.isConfirmPasswordHidden.value,
                validator: (value) => AppValidators.confirmPasswordValidator(
                  value,
                  controller.newPasswordController.text,
                ),
                prefixIcon: IconPath.lock,
                suffixIcon: AuthPasswordToggle(
                  isHidden: controller.isConfirmPasswordHidden.value,
                  onTap: controller.toggleConfirmPasswordVisibility,
                ),
              ),
            ),
            SizedBox(height: getHeight(AppDimensions.space20)),

            // Submit
            CustomButton(
              text: AppStrings.authSubmit.tr,
              icon: IconPath.lockOpen,
              onPressed: controller.submit,
            ),
          ],
        ),
      ),
    );
  }
}
