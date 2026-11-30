import 'package:flutter/material.dart';
import 'package:fleetly/core/core.dart';

/// One quick action: a round icon button with its label below. The main action is filled with the primary color, the others are outlined. Params: [icon]: SVG path from [IconPath]. [label]: the already translated label. [onTap]: called when tapped. [isPrimary]: fills the circle with the primary color. Defaults to false.
class HomeQuickAction extends StatelessWidget {
  final String icon;
  final String label;
  final VoidCallback onTap;
  final bool isPrimary;

  const HomeQuickAction({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.isPrimary = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: getRadius(AppDimensions.quickActionSize),
            height: getRadius(AppDimensions.quickActionSize),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isPrimary ? colors.primary : null,
              shape: BoxShape.circle,
              border: isPrimary
                  ? null
                  : Border.all(
                      color: colors.border,
                      width: AppDimensions.borderWidth1,
                    ),
              boxShadow: isPrimary
                  ? const [
                      BoxShadow(
                        color: AppColors.fabShadow,
                        offset: Offset(0, 4),
                        blurRadius: 5,
                      ),
                    ]
                  : null,
            ),
            child: CustomSvgIcon(
              assetName: icon,
              width: getRadius(AppDimensions.icon22),
              height: getRadius(AppDimensions.icon22),
              color: isPrimary ? colors.onPrimary : colors.primary,
            ),
          ),
          SizedBox(height: getHeight(AppDimensions.space8)),
          CustomText(
            text: label,
            style: textTheme.bodyMedium,
            color: colors.textPrimary,
            maxLines: 1,
          ),
        ],
      ),
    );
  }
}
