import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/home/controller/home_controller.dart';
import 'package:fleetly/features/home/widgets/home_vehicle_menu_item.dart';

/// The vehicle filter next to "Overview": a pill showing the picked vehicle (or "All Vehicles") that opens a menu of the user's vehicles. The pill turns primary while the menu is open or a vehicle is picked.
class HomeVehicleFilter extends GetView<HomeController> {
  // Menu value of the "All Vehicles" row.
  static const String _allVehiclesValue = '';

  const HomeVehicleFilter({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;

    return Obx(() {
      final vehicles = controller.dashboard.value?.vehicles ?? const [];
      final selected = controller.selectedVehicle.value;
      final isOpen = controller.isVehicleMenuOpen.value;
      final isActive = isOpen || selected != null;
      final foreground = isActive ? colors.primary : colors.textSecondary;

      return PopupMenuButton<String>(
        position: PopupMenuPosition.under,
        offset: Offset(0, getHeight(AppDimensions.space8)),
        constraints: BoxConstraints.tightFor(
          width: getWidth(AppDimensions.vehicleMenuWidth),
        ),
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
        onSelected: (id) => controller.selectVehicle(
          vehicles.firstWhereOrNull((vehicle) => vehicle.id == id),
        ),
        itemBuilder: (_) => [
          PopupMenuItem<String>(
            value: _allVehiclesValue,
            padding: EdgeInsets.zero,
            child: HomeVehicleMenuItem(
              vehicle: null,
              isSelected: selected == null,
              showDivider: vehicles.isNotEmpty,
            ),
          ),
          for (var index = 0; index < vehicles.length; index++)
            PopupMenuItem<String>(
              value: vehicles[index].id,
              padding: EdgeInsets.zero,
              child: HomeVehicleMenuItem(
                vehicle: vehicles[index],
                isSelected: vehicles[index].id == selected?.id,
                showDivider: index < vehicles.length - 1,
              ),
            ),
        ],

        // The pill
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: getWidth(AppDimensions.padding12),
            vertical: getHeight(AppDimensions.padding8),
          ),
          decoration: BoxDecoration(
            color: isActive ? colors.primarySoft : null,
            borderRadius: BorderRadius.circular(
              getRadius(AppDimensions.radius100),
            ),
            border: Border.all(
              color: isActive ? colors.primary : colors.border,
              width: AppDimensions.borderWidth1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomSvgIcon(
                assetName: IconPath.vehicles,
                width: getRadius(AppDimensions.icon12),
                height: getRadius(AppDimensions.icon12),
                color: foreground,
              ),
              SizedBox(width: getWidth(AppDimensions.space3)),
              CustomText(
                text: selected?.name ?? AppStrings.homeAllVehicles.tr,
                style: textTheme.bodySmall,
                color: foreground,
              ),
              SizedBox(width: getWidth(AppDimensions.space3)),
              RotatedBox(
                quarterTurns: isOpen ? 0 : 2,
                child: CustomSvgIcon(
                  assetName: IconPath.arrowUp,
                  width: getRadius(AppDimensions.icon12),
                  height: getRadius(AppDimensions.icon12),
                  color: foreground,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
