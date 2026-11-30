import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/garage/model/garage_vehicle.dart';

/// One row of the vehicle filter menu: the vehicle's round photo and name, highlighted with a check when selected. Params: [vehicle]: the vehicle, or null for the "All Vehicles" row. [isSelected]: highlights the row. [showDivider]: draws a thin line under the row.
class HomeVehicleMenuItem extends StatelessWidget {
  final Vehicle? vehicle;
  final bool isSelected;
  final bool showDivider;

  const HomeVehicleMenuItem({
    super.key,
    required this.vehicle,
    required this.isSelected,
    required this.showDivider,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: getWidth(AppDimensions.padding16),
        vertical: getHeight(AppDimensions.padding12),
      ),
      decoration: BoxDecoration(
        color: isSelected ? colors.primarySoft : null,
        border: showDivider
            ? Border(
                bottom: BorderSide(
                  color: colors.divider,
                  width: AppDimensions.borderWidth1,
                ),
              )
            : null,
      ),
      child: Row(
        children: [
          // Photo, or the vehicles icon for "All Vehicles"
          vehicle == null
              ? Container(
                  width: getRadius(AppDimensions.vehicleMenuPhotoSize),
                  height: getRadius(AppDimensions.vehicleMenuPhotoSize),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: colors.primarySoft,
                    shape: BoxShape.circle,
                  ),
                  child: CustomSvgIcon(
                    assetName: IconPath.vehicles,
                    width: getRadius(AppDimensions.icon14),
                    height: getRadius(AppDimensions.icon14),
                    color: colors.primary,
                  ),
                )
              : ClipOval(
                  child: Image.asset(
                    vehicle!.photo,
                    width: getRadius(AppDimensions.vehicleMenuPhotoSize),
                    height: getRadius(AppDimensions.vehicleMenuPhotoSize),
                    fit: BoxFit.cover,
                  ),
                ),
          SizedBox(width: getWidth(AppDimensions.space10)),

          // Name
          Expanded(
            child: CustomText(
              text: vehicle?.name ?? AppStrings.homeAllVehicles.tr,
              style: textTheme.bodyMedium,
              fontSize: AppDimensions.font13,
              fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
              color: isSelected ? colors.primary : colors.textPrimary,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (isSelected) ...[
            SizedBox(width: getWidth(AppDimensions.space8)),
            CustomSvgIcon(
              assetName: IconPath.tick,
              width: getRadius(AppDimensions.icon16),
              height: getRadius(AppDimensions.icon16),
              color: colors.primary,
            ),
          ],
        ],
      ),
    );
  }
}
