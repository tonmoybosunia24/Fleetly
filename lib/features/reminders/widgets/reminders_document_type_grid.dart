import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/reminders/controller/reminders_controller.dart';
import 'package:fleetly/features/reminders/model/reminders_reminder.dart';
import 'package:fleetly/features/reminders/widgets/reminders_document_type_option.dart';

/// Two-by-two selector grid for choosing the document type inside [RemindersAddSheet].
class RemindersDocumentTypeGrid extends GetView<RemindersController> {
  const RemindersDocumentTypeGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    final options = [
      (
        ReminderType.fitnessCertificate,
        AppStrings.reminderTypeFitnessShort,
        IconPath.documentValidation,
        colors.success,
        colors.successSoft,
      ),
      (
        ReminderType.insurance,
        AppStrings.documentInsurance,
        IconPath.securityCheck,
        colors.warning,
        colors.warningSoft,
      ),
      (
        ReminderType.taxToken,
        AppStrings.documentTaxToken,
        IconPath.invoice,
        colors.error,
        colors.errorSoft,
      ),
      (
        ReminderType.routePermit,
        AppStrings.reminderRoutePermit,
        IconPath.routeOutline,
        colors.primary,
        colors.primarySoft,
      ),
    ];

    return Obx(() {
      final selected = controller.selectedDocumentType.value;

      return Column(
        children: [
          Row(
            children: [
              Expanded(
                child: RemindersDocumentTypeOption(
                  label: options[0].$2.tr,
                  icon: options[0].$3,
                  iconColor: options[0].$4,
                  iconSoftColor: options[0].$5,
                  isSelected: selected == options[0].$1,
                  onTap: () => controller.selectDocumentType(options[0].$1),
                ),
              ),
              SizedBox(width: getWidth(AppDimensions.space10)),
              Expanded(
                child: RemindersDocumentTypeOption(
                  label: options[1].$2.tr,
                  icon: options[1].$3,
                  iconColor: options[1].$4,
                  iconSoftColor: options[1].$5,
                  isSelected: selected == options[1].$1,
                  onTap: () => controller.selectDocumentType(options[1].$1),
                ),
              ),
            ],
          ),
          SizedBox(height: getHeight(AppDimensions.space10)),
          Row(
            children: [
              Expanded(
                child: RemindersDocumentTypeOption(
                  label: options[2].$2.tr,
                  icon: options[2].$3,
                  iconColor: options[2].$4,
                  iconSoftColor: options[2].$5,
                  isSelected: selected == options[2].$1,
                  onTap: () => controller.selectDocumentType(options[2].$1),
                ),
              ),
              SizedBox(width: getWidth(AppDimensions.space10)),
              Expanded(
                child: RemindersDocumentTypeOption(
                  label: options[3].$2.tr,
                  icon: options[3].$3,
                  iconColor: options[3].$4,
                  iconSoftColor: options[3].$5,
                  isSelected: selected == options[3].$1,
                  onTap: () => controller.selectDocumentType(options[3].$1),
                ),
              ),
            ],
          ),
        ],
      );
    });
  }
}
