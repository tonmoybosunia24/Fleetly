import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/reminders/model/reminders_reminder.dart';

/// One reminder row: a colored circular icon badge, the reminder title and vehicle/driver name, and a status pill with the expiry date below. Params: [reminder]: the reminder to show.
class RemindersTile extends StatelessWidget {
  final Reminder reminder;

  const RemindersTile({super.key, required this.reminder});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;
    final status = reminder.statusOn();

    final (icon, title, badgeColor, badgeSoftColor) = switch (reminder.type) {
      ReminderType.fitnessCertificate => (
        IconPath.documentValidation,
        AppStrings.documentFitnessCertificate,
        colors.success,
        colors.successSoft,
      ),
      ReminderType.insurance => (
        IconPath.shieldHalf,
        AppStrings.documentInsurance,
        colors.warning,
        colors.warningSoft,
      ),
      ReminderType.taxToken => (
        IconPath.documentValidation,
        AppStrings.documentTaxToken,
        colors.error,
        colors.errorSoft,
      ),
      ReminderType.ait => (
        IconPath.receiptText,
        AppStrings.reminderAit,
        colors.info,
        colors.infoSoft,
      ),
      ReminderType.routePermit => (
        IconPath.navigation,
        AppStrings.reminderRoutePermit,
        colors.indigo,
        colors.indigoSoft,
      ),
      ReminderType.drivingLicense => (
        IconPath.idCard,
        AppStrings.reminderDrivingLicense,
        colors.indigo,
        colors.indigoSoft,
      ),
      ReminderType.registrationRenewal => (
        IconPath.bookOpen,
        AppStrings.reminderRegistrationRenewal,
        colors.teal,
        colors.tealSoft,
      ),
    };

    final (statusColor, statusLabel) = switch (status) {
      ReminderStatus.overdue => (colors.error, AppStrings.documentExpired),
      ReminderStatus.dueSoon => (
        colors.warning,
        AppStrings.remindersStatusExpiringSoon,
      ),
      ReminderStatus.upcoming => (
        colors.success,
        AppStrings.remindersStatusActive,
      ),
    };

    return Row(
      children: [
        // Type icon badge
        Container(
          width: getRadius(AppDimensions.iconContainerSize),
          height: getRadius(AppDimensions.iconContainerSize),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: badgeSoftColor,
            shape: BoxShape.circle,
            border: Border.all(
              color: badgeColor,
              width: AppDimensions.borderWidth1,
            ),
          ),
          child: CustomSvgIcon(
            assetName: icon,
            width: getRadius(AppDimensions.icon20),
            height: getRadius(AppDimensions.icon20),
            color: badgeColor,
          ),
        ),
        SizedBox(width: getWidth(AppDimensions.space8)),

        // Title and vehicle or driver name
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: title.tr,
                style: textTheme.labelMedium,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: getHeight(AppDimensions.space3)),
              CustomText(
                text: reminder.targetName,
                style: textTheme.bodySmall,
                color: colors.textMuted,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        SizedBox(width: getWidth(AppDimensions.space8)),

        // Status pill and expiry date
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: getWidth(AppDimensions.padding8),
                vertical: getHeight(AppDimensions.padding3),
              ),
              decoration: BoxDecoration(
                color: statusColor,
                borderRadius: BorderRadius.circular(
                  getRadius(AppDimensions.radius20),
                ),
                boxShadow: const [
                  BoxShadow(
                    color: AppColors.badgeShadow,
                    offset: Offset(0, 2),
                    blurRadius: 2,
                  ),
                ],
              ),
              child: CustomText(
                text: statusLabel.tr,
                style: textTheme.labelSmall,
                color: colors.onPrimary,
              ),
            ),
            SizedBox(height: getHeight(AppDimensions.space2)),
            CustomText(
              text: AppFormatters.date(reminder.expiryDate),
              style: textTheme.bodySmall,
              color: colors.textMuted,
            ),
          ],
        ),
      ],
    );
  }
}
