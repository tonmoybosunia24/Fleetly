import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/auth/controller/login_controller.dart';
import 'package:fleetly/features/auth/widgets/auth_checkbox.dart';
import 'package:fleetly/features/auth/widgets/auth_form_layout.dart';
import 'package:fleetly/features/auth/widgets/auth_or_divider.dart';
import 'package:fleetly/features/auth/widgets/auth_password_toggle.dart';
import 'package:fleetly/features/auth/widgets/auth_prompt_link.dart';
import 'package:fleetly/features/auth/widgets/auth_social_button.dart';
import 'package:fleetly/routes/app_routes.dart';

/// The login screen of the auth flow: email & password fields, remember me, sign in, forgot password, social sign-in and a link to sign up.
class LoginScreen extends GetView<LoginController> {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
              text: AppStrings.loginTitle.tr,
              style: textTheme.displayLarge,
              textAlign: TextAlign.center,
            ),
            SizedBox(height: getHeight(AppDimensions.space40)),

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

            // Remember me
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: Obx(
                () => AuthCheckbox(
                  value: controller.rememberMe.value,
                  label: AppStrings.loginRememberMe.tr,
                  onTap: controller.toggleRememberMe,
                ),
              ),
            ),
            SizedBox(height: getHeight(AppDimensions.space20)),

            // Sign in
            CustomButton(
              text: AppStrings.authSignIn.tr,
              trailingIcon: IconPath.arrowRight,
              onPressed: controller.signIn,
            ),
            SizedBox(height: getHeight(AppDimensions.space24)),

            // Forgot password
            Center(
              child: GestureDetector(
                onTap: () => Get.toNamed(AppRoutes.forgotPassword),
                child: CustomText(
                  text: AppStrings.loginForgotPassword.tr,
                  style: textTheme.bodyLarge,
                ),
              ),
            ),
            SizedBox(height: getHeight(AppDimensions.space24)),

            // Or continue with
            const AuthOrDivider(),
            SizedBox(height: getHeight(AppDimensions.space24)),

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
            SizedBox(height: getHeight(AppDimensions.space24)),

            // Sign up
            AuthPromptLink(
              message: AppStrings.authNoAccount.tr,
              actionText: AppStrings.authSignUp.tr,
              onTap: () => Get.offNamed(AppRoutes.register),
            ),
          ],
        ),
      ),
    );
  }
}
