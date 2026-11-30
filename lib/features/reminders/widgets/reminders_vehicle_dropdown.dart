import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/reminders/controller/reminders_controller.dart';
import 'package:fleetly/features/reminders/widgets/reminders_vehicle_menu_item.dart';

/// Anchored vehicle dropdown field inside [RemindersAddSheet]: opens a full-width menu of the user's vehicles with photos, plate numbers and a tick on the selected row.
class RemindersVehicleDropdown extends GetView<RemindersController> {
  const RemindersVehicleDropdown({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;

    return LayoutBuilder(
      builder: (context, constraints) => Obx(() {
        final vehicles = controller.vehicles;
        final selected = controller.selectedVehicle.value;
        final isOpen = controller.isVehicleMenuOpen.value;

        return PopupMenuButton<String>(
          position: PopupMenuPosition.under,
          offset: Offset(0, getHeight(AppDimensions.space8)),
          constraints: BoxConstraints.tightFor(width: constraints.maxWidth),
          menuPadding: EdgeInsets.zero,
          color: colors.surface,
          elevation: AppDimensions.space4,
          shadowColor: AppColors.cardShadow,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              getRadius(AppDimensions.radius16),
            ),
            side: BorderSide(
              color: colors.divider,
              width: AppDimensions.borderWidth1,
            ),
          ),
          onOpened: controller.onVehicleMenuOpened,
          onCanceled: controller.onVehicleMenuClosed,
          onSelected: (id) {
            final picked = vehicles.firstWhereOrNull((item) => item.id == id);
            if (picked != null) controller.pickVehicle(picked);
          },
          itemBuilder: (_) => [
            for (var index = 0; index < vehicles.length; index++)
              PopupMenuItem<String>(
                value: vehicles[index].id,
                padding: EdgeInsets.zero,
                child: RemindersVehicleMenuItem(
                  vehicle: vehicles[index],
                  isSelected: vehicles[index].id == selected?.id,
                  showDivider: index < vehicles.length - 1,
                ),
              ),
          ],
          child: Container(
            height: getHeight(AppDimensions.inputHeight),
            padding: EdgeInsets.symmetric(
              horizontal: getWidth(AppDimensions.padding16),
            ),
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(
                getRadius(AppDimensions.radius100),
              ),
              border: Border.all(
                color: isOpen ? colors.primary : colors.border,
                width: isOpen
                    ? AppDimensions.borderWidth15
                    : AppDimensions.borderWidth1,
              ),
            ),
            child: Row(
              children: [
                if (selected == null)
                  CustomSvgIcon(
                    assetName: IconPath.carFront,
                    width: getRadius(AppDimensions.icon20),
                    height: getRadius(AppDimensions.icon20),
                    color: colors.textHint,
                  )
                else
                  ClipOval(
                    child: Image.asset(
                      selected.photo,
                      width: getRadius(AppDimensions.vehicleMenuPhotoSize),
                      height: getRadius(AppDimensions.vehicleMenuPhotoSize),
                      fit: BoxFit.cover,
                    ),
                  ),
                SizedBox(width: getWidth(AppDimensions.space10)),
                Expanded(
                  child: CustomText(
                    text: selected?.name ?? AppStrings.reminderVehicleHint.tr,
                    style: selected == null
                        ? textTheme.bodyMedium
                        : textTheme.labelMedium,
                    color: selected == null
                        ? colors.textHint
                        : colors.textPrimary,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(width: getWidth(AppDimensions.space10)),
                RotatedBox(
                  quarterTurns: isOpen ? 2 : 0,
                  child: CustomSvgIcon(
                    assetName: IconPath.arrowDown,
                    width: getRadius(AppDimensions.icon18),
                    height: getRadius(AppDimensions.icon18),
                    color: isOpen ? colors.primary : colors.textMuted,
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
