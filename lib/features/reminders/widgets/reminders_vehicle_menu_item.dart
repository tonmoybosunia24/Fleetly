import 'package:flutter/material.dart';
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/garage/model/garage_vehicle.dart';

/// One row inside [RemindersVehicleDropdown]: circular vehicle photo, name and plate number, highlighted with a tick when selected. Params: [vehicle]: the vehicle to display. [isSelected]: highlights the row and shows a trailing tick. [showDivider]: draws a thin divider line under the row.
class RemindersVehicleMenuItem extends StatelessWidget {
  final Vehicle vehicle;
  final bool isSelected;
  final bool showDivider;

  const RemindersVehicleMenuItem({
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
          ClipOval(
            child: Image.asset(
              vehicle.photo,
              width: getRadius(AppDimensions.iconContainerSmall),
              height: getRadius(AppDimensions.iconContainerSmall),
              fit: BoxFit.cover,
            ),
          ),
          SizedBox(width: getWidth(AppDimensions.space12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: vehicle.name,
                  style: textTheme.bodyMedium,
                  fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
                  color: isSelected ? colors.primary : colors.textPrimary,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (vehicle.plateNumber != null) ...[
                  SizedBox(height: getHeight(AppDimensions.space2)),
                  CustomText(
                    text: vehicle.plateNumber!,
                    style: textTheme.bodySmall,
                    color: colors.textMuted,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ],
            ),
          ),
          if (isSelected) ...[
            SizedBox(width: getWidth(AppDimensions.space8)),
            CustomSvgIcon(
              assetName: IconPath.tick,
              width: getRadius(AppDimensions.icon18),
              height: getRadius(AppDimensions.icon18),
              color: colors.primary,
            ),
          ],
        ],
      ),
    );
  }
}
