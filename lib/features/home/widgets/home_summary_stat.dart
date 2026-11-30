import 'package:flutter/material.dart';
import 'package:fleetly/core/core.dart';

/// One small figure at the bottom of the summary card: a label above its value. Params: [label]: the already translated label, e.g. Trips. [value]: the formatted value, e.g. 1,280 km.
class HomeSummaryStat extends StatelessWidget {
  final String label;
  final String value;

  const HomeSummaryStat({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          text: label,
          style: textTheme.labelSmall,
          fontWeight: FontWeight.w400,
          color: colors.onPrimaryMuted,
        ),
        CustomText(
          text: value,
          style: textTheme.titleSmall,
          color: colors.onPrimary,
        ),
      ],
    );
  }
}
