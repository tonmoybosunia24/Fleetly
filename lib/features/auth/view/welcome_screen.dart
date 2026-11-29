import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/auth/controller/welcome_controller.dart';
import 'package:fleetly/features/auth/widgets/auth_or_divider.dart';
import 'package:fleetly/features/auth/widgets/auth_prompt_link.dart';
import 'package:fleetly/features/auth/widgets/auth_social_outlined_button.dart';
import 'package:fleetly/routes/app_routes.dart';

/// The welcome screen that starts the auth flow: an illustration, social sign-in buttons, a Sign In button and a link to sign up.
class WelcomeScreen extends GetView<WelcomeController> {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxContentWidth),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: getHeight(AppDimensions.space24),
              ),
              // Illustration and actions stay together in the vertical center.
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Illustration: shrinks on short screens so the actions always fit.
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: CustomSvgIcon(
                        assetName: IllustrationPath.welcome,
                        width: getRadius(AppDimensions.welcomeIllustrationSize),
                        height: getRadius(
                          AppDimensions.welcomeIllustrationSize,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: getHeight(AppDimensions.space20)),

                  // Title
                  CustomText(
                    text: AppStrings.welcomeTitle.tr,
                    style: textTheme.displayLarge,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: getHeight(AppDimensions.space16)),

                  // Social sign in
                  AuthSocialOutlinedButton(
                    icon: IconPath.facebook,
                    iconSize: AppDimensions.icon20,
                    text: AppStrings.authContinueWithFacebook.tr,
                    onTap: controller.continueWithFacebook,
                  ),
                  SizedBox(height: getHeight(AppDimensions.space20)),
                  AuthSocialOutlinedButton(
                    icon: IconPath.google,
                    iconSize: AppDimensions.icon18,
                    text: AppStrings.authContinueWithGoogle.tr,
                    onTap: controller.continueWithGoogle,
                  ),
                  SizedBox(height: getHeight(AppDimensions.space24)),

                  // Or continue with
                  const AuthOrDivider(),
                  SizedBox(height: getHeight(AppDimensions.space24)),

                  // Sign in
                  CustomButton(
                    text: AppStrings.authSignIn.tr,
                    trailingIcon: IconPath.arrowRight,
                    onPressed: () => Get.toNamed(AppRoutes.login),
                  ),
                  SizedBox(height: getHeight(AppDimensions.space16)),

                  // Sign up
                  AuthPromptLink(
                    message: AppStrings.authNoAccount.tr,
                    actionText: AppStrings.authSignUp.tr,
                    onTap: () => Get.toNamed(AppRoutes.register),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
