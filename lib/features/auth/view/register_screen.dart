import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/auth/controller/register_controller.dart';
import 'package:fleetly/features/auth/widgets/auth_checkbox.dart';
import 'package:fleetly/features/auth/widgets/auth_form_layout.dart';
import 'package:fleetly/features/auth/widgets/auth_or_divider.dart';
import 'package:fleetly/features/auth/widgets/auth_password_toggle.dart';
import 'package:fleetly/features/auth/widgets/auth_prompt_link.dart';
import 'package:fleetly/features/auth/widgets/auth_social_button.dart';
import 'package:fleetly/routes/app_routes.dart';

/// The register screen of the auth flow: name, email, password and confirm password fields, the terms agreement, sign up, social sign-in and a link to sign in.
class RegisterScreen extends GetView<RegisterController> {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;

    return Obx(
      () => Form(
        key: controller.formKey,
        autovalidateMode: controller.autovalidateMode.value,
        child: AuthFormLayout(
          onBack: controller.goBack,
          children: [
            // Title
            CustomText(
              text: AppStrings.registerTitle.tr,
              style: textTheme.displayLarge,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: getHeight(AppDimensions.space40)),

            // Name
            CustomTextField(
              controller: controller.nameController,
              hintText: AppStrings.registerNameHint.tr,
              keyboardType: TextInputType.name,
              validator: (value) => AppValidators.defaultValidator(
                value,
                fieldName: AppStrings.registerName.tr,
              ),
              prefixIcon: IconPath.user,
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
            SizedBox(height: getHeight(AppDimensions.space20)),

            // Password
            Obx(
              () => CustomTextField(
                controller: controller.passwordController,
                hintText: AppStrings.authPasswordHint.tr,
                isPassword: controller.isPasswordHidden.value,
                validator: AppValidators.passwordValidator,
                prefixIcon: IconPath.lock,
                suffixIcon: AuthPasswordToggle(
                  isHidden: controller.isPasswordHidden.value,
                  onTap: controller.togglePasswordVisibility,
                ),
              ),
            ),
            SizedBox(height: getHeight(AppDimensions.space20)),

            // Confirm password
            Obx(
              () => CustomTextField(
                controller: controller.confirmPasswordController,
                hintText: AppStrings.registerConfirmPasswordHint.tr,
                isPassword: controller.isConfirmPasswordHidden.value,
                validator: (value) => AppValidators.confirmPasswordValidator(
                  value,
                  controller.passwordController.text,
                ),
                prefixIcon: IconPath.lock,
                suffixIcon: AuthPasswordToggle(
                  isHidden: controller.isConfirmPasswordHidden.value,
                  onTap: controller.toggleConfirmPasswordVisibility,
                ),
              ),
            ),
            SizedBox(height: getHeight(AppDimensions.space20)),

            // Terms agreement
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Obx(
                () => AuthCheckbox(
                  value: controller.agreedToTerms.value,
                  label: AppStrings.registerAgreeTerms.tr,
                  hasError: controller.showTermsError.value,
                  onTap: controller.toggleTerms,
                ),
              ),
            ),
            Obx(
              () => controller.showTermsError.value
                  ? Padding(
                      padding: EdgeInsets.only(
                        top: getHeight(AppDimensions.space6),
                      ),
                      child: CustomText(
                        text: AppStrings.registerTermsRequired.tr,
                        style: textTheme.bodySmall,
                        color: colors.error,
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
            SizedBox(height: getHeight(AppDimensions.space20)),

            // Sign up
            CustomButton(
              text: AppStrings.authSignUp.tr,
              icon: IconPath.account,
              onPressed: controller.signUp,
            ),
            SizedBox(height: getHeight(AppDimensions.space24)),

            // Or continue with
            const AuthOrDivider(),
            SizedBox(height: getHeight(AppDimensions.space18)),

            // Social sign in
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AuthSocialButton(
                  icon: IconPath.facebook,
                  iconSize: AppDimensions.icon30,
                  onTap: () {},
                ),
                SizedBox(width: getWidth(AppDimensions.space10)),
                AuthSocialButton(
                  icon: IconPath.google,
                  iconSize: AppDimensions.icon24,
                  onTap: () {},
                ),
              ],
            ),
            SizedBox(height: getHeight(AppDimensions.space30)),

            // Sign in
            AuthPromptLink(
              message: AppStrings.authHaveAccount.tr,
              actionText: AppStrings.authSignIn.tr,
              onTap: () => Get.offNamed(AppRoutes.login),
            ),
          ],
        ),
      ),
    );
  }
}
