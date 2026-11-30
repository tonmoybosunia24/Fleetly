import 'package:flutter/material.dart';
import 'package:fleetly/core/core.dart';

/// A centered muted question followed by a primary link, e.g. "Don't have an Account? Sign Up". Params: [message]: the already translated question. [actionText]: the already translated link label. [onTap]: called when the link is tapped.
class AuthPromptLink extends StatelessWidget {
  final String message;
  final String actionText;
  final VoidCallback onTap;

  const AuthPromptLink({
    super.key,
    required this.message,
    required this.actionText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;

    return Wrap(
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: getWidth(AppDimensions.space5),
      children: [
        CustomText(
          text: message,
          style: textTheme.bodyMedium,
          color: colors.textMuted,
        ),
        GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: CustomText(
            text: actionText,
            style: textTheme.titleMedium,
            color: colors.primary,
          ),
        ),
      ],
    );
  }
}
