import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';

/// Toggle card for enabling or disabling the 7-day advance reminder notification. Params: [enabled]: current toggle state. [onToggle]: called when tapped.
class RemindersRemindMeTile extends StatelessWidget {
  final bool enabled;
  final VoidCallback onToggle;

  const RemindersRemindMeTile({
    super.key,
    required this.enabled,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;

    return GestureDetector(
      onTap: onToggle,
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: getWidth(AppDimensions.padding14),
          vertical: getHeight(AppDimensions.padding12),
        ),
        decoration: BoxDecoration(
          color: colors.surfaceVariant,
          borderRadius: BorderRadius.circular(
            getRadius(AppDimensions.radius16),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: getRadius(AppDimensions.iconContainerSmall),
              height: getRadius(AppDimensions.iconContainerSmall),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: colors.surface,
                shape: BoxShape.circle,
              ),
              child: CustomSvgIcon(
                assetName: IconPath.notification,
                width: getRadius(AppDimensions.icon18),
                height: getRadius(AppDimensions.icon18),
                color: colors.primary,
              ),
            ),
            SizedBox(width: getWidth(AppDimensions.space12)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: AppStrings.reminderRemindMe.tr,
                    style: textTheme.labelMedium,
                  ),
                  SizedBox(height: getHeight(AppDimensions.space2)),
                  CustomText(
                    text: AppStrings.reminderDaysBefore.tr,
                    style: textTheme.bodySmall,
                    fontSize: AppDimensions.font13,
                    color: colors.textMuted,
                  ),
                ],
              ),
            ),
            SizedBox(width: getWidth(AppDimensions.space12)),
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: getWidth(AppDimensions.toggleWidth),
              height: getHeight(AppDimensions.toggleHeight),
              padding: EdgeInsets.all(getRadius(AppDimensions.space3)),
              alignment: enabled
                  ? AlignmentDirectional.centerEnd
                  : AlignmentDirectional.centerStart,
              decoration: BoxDecoration(
                color: enabled ? colors.primary : colors.border,
                borderRadius: BorderRadius.circular(
                  getRadius(AppDimensions.radius100),
                ),
              ),
              child: Container(
                width: getRadius(AppDimensions.toggleKnobSize),
                height: getRadius(AppDimensions.toggleKnobSize),
                decoration: BoxDecoration(
                  color: colors.onPrimary,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
