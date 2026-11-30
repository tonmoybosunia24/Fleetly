import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/garage/model/garage_vehicle_document.dart';
import 'package:fleetly/features/home/widgets/home_icon_badge.dart';

/// One upcoming reminder: the document's icon, name and expiry date, and a status pill colored green (valid), yellow (expires soon) or red (expired). Params: [document]: the document to show.
class HomeReminderTile extends StatelessWidget {
  final VehicleDocument document;

  const HomeReminderTile({super.key, required this.document});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;
    final status = document.statusOn();

    final (statusColor, statusSoftColor, statusLabel) = switch (status) {
      VehicleDocumentStatus.valid => (
        colors.success,
        colors.successSoft,
        AppStrings.documentValid,
      ),
      VehicleDocumentStatus.expiresSoon => (
        colors.warning,
        colors.warningSoft,
        AppStrings.documentExpiresSoon,
      ),
      VehicleDocumentStatus.expired => (
        colors.error,
        colors.errorSoft,
        AppStrings.documentExpired,
      ),
    };

    final (icon, title) = switch (document.type) {
      VehicleDocumentType.fitnessCertificate => (
        IconPath.documentValidation,
        AppStrings.documentFitnessCertificate,
      ),
      VehicleDocumentType.insurance => (
        IconPath.shieldHalf,
        AppStrings.documentInsurance,
      ),
      VehicleDocumentType.taxToken => (
        IconPath.documentValidation,
        AppStrings.documentTaxToken,
      ),
    };

    return Row(
      children: [
        HomeIconBadge(
          icon: icon,
          iconSize: AppDimensions.icon20,
          color: statusColor,
          softColor: statusSoftColor,
        ),
        SizedBox(width: getWidth(AppDimensions.space8)),

        // Name and expiry date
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
                text: AppFormatters.date(document.expiryDate),
                style: textTheme.bodyMedium,
              ),
            ],
          ),
        ),
        SizedBox(width: getWidth(AppDimensions.space8)),

        // Status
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
            style: textTheme.bodySmall,
            color: colors.onPrimary,
          ),
        ),
      ],
    );
  }
}
