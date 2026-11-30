import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/reminders/controller/reminders_controller.dart';
import 'package:fleetly/features/reminders/widgets/reminders_date_picker.dart';
import 'package:fleetly/features/reminders/widgets/reminders_document_type_grid.dart';
import 'package:fleetly/features/reminders/widgets/reminders_picker_field.dart';
import 'package:fleetly/features/reminders/widgets/reminders_remind_me_tile.dart';
import 'package:fleetly/features/reminders/widgets/reminders_sheet_header.dart';
import 'package:fleetly/features/reminders/widgets/reminders_upload_box.dart';
import 'package:fleetly/features/reminders/widgets/reminders_vehicle_dropdown.dart';

/// Modal bottom sheet for adding a new vehicle document reminder.
class RemindersAddSheet extends GetView<RemindersController> {
  const RemindersAddSheet({super.key});

  // Opens the themed third-party calendar picker to choose an expiry date.
  Future<void> _pickExpiryDate(BuildContext context) async {
    final picked = await RemindersDatePicker.show(
      context,
      initialDate: controller.selectedExpiryDate.value,
    );
    if (picked != null) {
      controller.setExpiryDate(picked);
    }
  }

  // Validates and saves the reminder, closing the sheet on success.
  Future<void> _submit(BuildContext context) async {
    final saved = await controller.saveReminder();
    if (!saved || !context.mounted) return;
    Get.back<void>();
    ScaffoldMessenger.maybeOf(context)?.showSnackBar(
      SnackBar(
        content: CustomText(
          text: AppStrings.reminderSaved.tr,
          style: context.textTheme.bodyMedium,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;

    return SafeArea(
      top: false,
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxContentWidth),
          child: SingleChildScrollView(
            padding: EdgeInsets.only(
              left: horizontalPadding,
              right: horizontalPadding,
              bottom:
                  MediaQuery.viewInsetsOf(context).bottom +
                  getHeight(AppDimensions.padding24),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                RemindersSheetHeader(
                  title: AppStrings.remindersAdd.tr,
                  subtitle: AppStrings.remindersAddSubtitle.tr,
                ),
                SizedBox(height: getHeight(AppDimensions.space16)),

                // Vehicle dropdown
                CustomText(
                  text: AppStrings.reminderVehicleLabel.tr,
                  style: textTheme.labelMedium,
                ),
                SizedBox(height: getHeight(AppDimensions.space8)),
                const RemindersVehicleDropdown(),
                SizedBox(height: getHeight(AppDimensions.space16)),

                // Document type grid
                CustomText(
                  text: AppStrings.reminderDocumentTypeLabel.tr,
                  style: textTheme.labelMedium,
                ),
                SizedBox(height: getHeight(AppDimensions.space10)),
                const RemindersDocumentTypeGrid(),
                SizedBox(height: getHeight(AppDimensions.space16)),

                // Document name
                CustomText(
                  text: AppStrings.reminderDocumentNameLabel.tr,
                  style: textTheme.labelMedium,
                ),
                SizedBox(height: getHeight(AppDimensions.space8)),
                CustomTextField(
                  controller: controller.documentNameController,
                  hintText: AppStrings.reminderDocumentNameHint.tr,
                  prefixIcon: IconPath.file,
                ),
                SizedBox(height: getHeight(AppDimensions.space16)),

                // Expiry date picker field
                CustomText(
                  text: AppStrings.reminderExpiryDateLabel.tr,
                  style: textTheme.labelMedium,
                ),
                SizedBox(height: getHeight(AppDimensions.space8)),
                Obx(() {
                  final date = controller.selectedExpiryDate.value;
                  return RemindersPickerField(
                    icon: IconPath.calendar,
                    text: date == null
                        ? AppStrings.reminderExpiryDateHint.tr
                        : AppFormatters.date(date),
                    isPlaceholder: date == null,
                    onTap: () => _pickExpiryDate(context),
                  );
                }),
                SizedBox(height: getHeight(AppDimensions.space16)),

                // Remind me toggle row
                Obx(
                  () => RemindersRemindMeTile(
                    enabled: controller.remindMe.value,
                    onToggle: () =>
                        controller.toggleRemindMe(!controller.remindMe.value),
                  ),
                ),
                SizedBox(height: getHeight(AppDimensions.space16)),

                // Dashed attachment upload box
                RemindersUploadBox(
                  onTap: () {
                    ScaffoldMessenger.maybeOf(context)?.showSnackBar(
                      SnackBar(
                        content: CustomText(
                          text: AppStrings.comingSoon.tr,
                          style: textTheme.bodyMedium,
                        ),
                      ),
                    );
                  },
                ),

                Obx(() {
                  final error = controller.formError.value;
                  if (error == null) return const SizedBox.shrink();
                  return Padding(
                    padding: EdgeInsets.only(
                      top: getHeight(AppDimensions.space12),
                    ),
                    child: CustomText(
                      text: error,
                      style: textTheme.bodySmall,
                      color: colors.error,
                    ),
                  );
                }),
                SizedBox(height: getHeight(AppDimensions.space16)),

                // Save button
                Obx(
                  () => CustomButton(
                    text: AppStrings.reminderSave.tr,
                    icon: IconPath.checkmarkCircle,
                    isLoading: controller.isSubmitting.value,
                    onPressed: () => _submit(context),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
