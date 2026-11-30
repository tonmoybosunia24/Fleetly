import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';

/// A home section title with an optional "See all" link on the end side. Params: [title]: the already translated title. [onSeeAll]: called when "See all" is tapped; the link is hidden when null.
class HomeSectionHeader extends StatelessWidget {
  final String title;
  final VoidCallback? onSeeAll;

  const HomeSectionHeader({super.key, required this.title, this.onSeeAll});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;

    return Row(
      children: [
        Expanded(
          child: CustomText(
            text: title,
            style: textTheme.titleMedium,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (onSeeAll != null)
          GestureDetector(
            onTap: onSeeAll,
            behavior: HitTestBehavior.opaque,
            child: CustomText(
              text: AppStrings.homeSeeAll.tr,
              style: textTheme.labelMedium,
              color: colors.primary,
            ),
          ),
      ],
    );
  }
}
