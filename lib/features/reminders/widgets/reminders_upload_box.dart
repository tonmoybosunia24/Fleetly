import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/reminders/widgets/reminders_dashed_border_painter.dart';

/// Dashed upload container for attaching an optional document photo or PDF. Params: [onTap]: called when tapped.
class RemindersUploadBox extends StatelessWidget {
  final VoidCallback onTap;

  const RemindersUploadBox({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: CustomPaint(
        foregroundPainter: RemindersDashedBorderPainter(
          color: colors.textHint,
          radius: getRadius(AppDimensions.radius16),
          strokeWidth: AppDimensions.borderWidth1,
        ),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: getWidth(AppDimensions.padding16),
            vertical: getHeight(AppDimensions.padding28),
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
                width: getRadius(AppDimensions.iconContainerSize),
                height: getRadius(AppDimensions.iconContainerSize),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: colors.primarySoft,
                  shape: BoxShape.circle,
                ),
                child: CustomSvgIcon(
                  assetName: IconPath.cloudUpload,
                  width: getRadius(AppDimensions.icon20),
                  height: getRadius(AppDimensions.icon20),
                  color: colors.primary,
                ),
              ),
              SizedBox(width: getWidth(AppDimensions.space12)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: AppStrings.reminderUploadTitle.tr,
                      style: textTheme.labelMedium,
                    ),
                    SizedBox(height: getHeight(AppDimensions.space2)),
                    CustomText(
                      text: AppStrings.reminderUploadSubtitle.tr,
                      style: textTheme.bodySmall,
                      fontSize: AppDimensions.font13,
                      color: colors.textMuted,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
