import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/auth/controller/otp_verification_controller.dart';
import 'package:fleetly/features/auth/widgets/auth_form_layout.dart';
import 'package:fleetly/features/auth/widgets/auth_header.dart';
import 'package:fleetly/features/auth/widgets/auth_otp_input.dart';
import 'package:fleetly/features/auth/widgets/auth_prompt_link.dart';

/// The second step of resetting a password: enter the code sent by email, with a countdown before a new code can be requested.
class OtpVerificationScreen extends GetView<OtpVerificationController> {
  const OtpVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;
    final length = {'length': '${OtpVerificationController.codeLength}'};

    return AuthFormLayout(
      onBack: controller.goBack,
      children: [
        // Title
        AuthHeader(
          title: AppStrings.otpTitle.tr,
          subtitle: AppStrings.otpSubtitle.trParams(length),
        ),
        SizedBox(height: getHeight(AppDimensions.space20)),

        // Code
        Obx(
          () => AuthOtpInput(
            controller: controller.codeController,
            length: OtpVerificationController.codeLength,
            hasError: controller.showCodeError.value,
          ),
        ),
        Obx(
          () => controller.showCodeError.value
              ? Padding(
                  padding: EdgeInsets.only(
                    top: getHeight(AppDimensions.space8),
                  ),
                  child: CustomText(
                    text: AppStrings.otpCodeRequired.trParams(length),
                    style: textTheme.bodySmall,
                    color: colors.error,
                    textAlign: TextAlign.center,
                  ),
                )
              : const SizedBox.shrink(),
        ),
        SizedBox(height: getHeight(AppDimensions.space20)),

        // Submit
        CustomButton(
          text: AppStrings.authSubmit.tr,
          icon: IconPath.checkmarkCircle,
          onPressed: controller.submit,
        ),
        SizedBox(height: getHeight(AppDimensions.space14)),

        // Resend: a countdown first, then a link
        Obx(
          () => AuthPromptLink(
            message: AppStrings.otpNoCode.tr,
            actionText: controller.canResend
                ? AppStrings.otpResend.tr
                : AppStrings.otpCountdown.trParams({
                    'time': controller.countdownText,
                  }),
            onTap: controller.resend,
          ),
        ),
      ],
    );
  }
}
