import 'package:flutter/material.dart';
import 'package:fleetly/core/core.dart';

/// A round, softly tinted badge with a colored border and icon, at the start of the reminder and expense rows. Params: [icon]: SVG path from [IconPath]. [iconSize]: icon size from [AppDimensions]. [color]: border and icon color. [softColor]: background tint, the matching `*Soft` color.
class HomeIconBadge extends StatelessWidget {
  final String icon;
  final double iconSize;
  final Color color;
  final Color softColor;

  const HomeIconBadge({
    super.key,
    required this.icon,
    required this.iconSize,
    required this.color,
    required this.softColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: getRadius(AppDimensions.iconContainerSize),
      height: getRadius(AppDimensions.iconContainerSize),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: softColor,
        shape: BoxShape.circle,
        border: Border.all(color: color, width: AppDimensions.borderWidth1),
      ),
      child: CustomSvgIcon(
        assetName: icon,
        width: getRadius(iconSize),
        height: getRadius(iconSize),
        color: color,
      ),
    );
  }
}
