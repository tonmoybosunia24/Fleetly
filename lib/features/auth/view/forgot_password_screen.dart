import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/auth/controller/forgot_password_controller.dart';
import 'package:fleetly/features/auth/widgets/auth_form_layout.dart';
import 'package:fleetly/features/auth/widgets/auth_header.dart';
import 'package:fleetly/features/auth/widgets/auth_prompt_link.dart';

/// The first step of resetting a password: asks for the account's email and sends a one-time code to it.
class ForgotPasswordScreen extends GetView<ForgotPasswordController> {
  const ForgotPasswordScreen({super.key});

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
              title: AppStrings.forgotPasswordTitle.tr,
              subtitle: AppStrings.forgotPasswordSubtitle.tr,
            ),
            SizedBox(height: getHeight(AppDimensions.space20)),

            // Email
            CustomTextField(
              controller: controller.emailController,
              hintText: AppStrings.authEmailHint.tr,
              keyboardType: TextInputType.emailAddress,
              validator: AppValidators.emailValidator,
              prefixIcon: IconPath.mail,
            ),
            SizedBox(height: getHeight(AppDimensions.space30)),

            // Send code
            CustomButton(
              text: AppStrings.forgotPasswordSendOtp.tr,
              icon: IconPath.deliverySent,
              onPressed: controller.sendOtp,
            ),
            SizedBox(height: getHeight(AppDimensions.space14)),

            // Back to sign in
            AuthPromptLink(
              message: AppStrings.forgotPasswordRemember.tr,
              actionText: AppStrings.authSignIn.tr,
              onTap: controller.goBack,
            ),
          ],
        ),
      ),
    );
  }
}
