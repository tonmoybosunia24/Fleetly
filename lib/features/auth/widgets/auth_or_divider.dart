import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';

/// The "Or Continue With" separator of the auth screens: a muted label between two thin lines.
class AuthOrDivider extends StatelessWidget {
  const AuthOrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;

    return Row(
      children: [
        Expanded(
          child: Divider(
            color: colors.border,
            thickness: AppDimensions.borderWidth1,
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: getWidth(AppDimensions.space8),
          ),
          child: CustomText(
            text: AppStrings.authOrContinueWith.tr,
            style: textTheme.bodyMedium,
            color: colors.textMuted,
          ),
        ),
        Expanded(
          child: Divider(
            color: colors.border,
            thickness: AppDimensions.borderWidth1,
          ),
        ),
      ],
    );
  }
}
