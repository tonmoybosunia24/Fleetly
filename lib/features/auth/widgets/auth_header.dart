import 'package:flutter/material.dart';
import 'package:fleetly/core/core.dart';

/// The centered title of an auth screen with an optional explanation below it. Params: [title]: the already translated title. [subtitle]: the already translated explanation, hidden when null.
class AuthHeader extends StatelessWidget {
  final String title;
  final String? subtitle;

  const AuthHeader({super.key, required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CustomText(
          text: title,
          style: textTheme.displayLarge,
          textAlign: TextAlign.center,
        ),
        if (subtitle != null) ...[
          SizedBox(height: getHeight(AppDimensions.space14)),
          CustomText(
            text: subtitle!,
            style: textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ],
    );
  }
}
