import 'package:flutter/material.dart';
import 'package:fleetly/core/core.dart';

/// A small translucent white pill on the summary card, e.g. the month or "Full Report". Params: [text]: the already translated label. [onTap]: called when tapped; the pill is not tappable when null.
class HomeCardPill extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;

  const HomeCardPill({super.key, required this.text, this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: getWidth(AppDimensions.padding10),
          vertical: getHeight(AppDimensions.padding3),
        ),
        decoration: BoxDecoration(
          color: colors.onPrimaryTint,
          borderRadius: BorderRadius.circular(
            getRadius(AppDimensions.radius20),
          ),
        ),
        child: CustomText(
          text: text,
          style: textTheme.labelSmall,
          color: colors.onPrimary,
        ),
      ),
    );
  }
}
