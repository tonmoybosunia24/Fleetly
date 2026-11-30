import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';

/// The floating "Start Trip" pill at the bottom of the home tab. Params: [onTap]: called when tapped.
class HomeStartTripButton extends StatelessWidget {
  final VoidCallback onTap;

  const HomeStartTripButton({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(getRadius(AppDimensions.radius100)),
        boxShadow: const [
          BoxShadow(
            color: AppColors.fabShadow,
            offset: Offset(0, 6),
            blurRadius: 16,
          ),
        ],
      ),
      child: Material(
        color: colors.primary,
        shape: const StadiumBorder(),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: EdgeInsetsDirectional.only(
              start: getWidth(AppDimensions.padding18),
              end: getWidth(AppDimensions.padding20),
              top: getHeight(AppDimensions.padding12),
              bottom: getHeight(AppDimensions.padding12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomSvgIcon(
                  assetName: IconPath.car,
                  width: getRadius(AppDimensions.icon22),
                  height: getRadius(AppDimensions.icon22),
                  color: colors.onPrimary,
                ),
                SizedBox(width: getWidth(AppDimensions.space8)),
                CustomText(
                  text: AppStrings.homeStartTrip.tr,
                  style: textTheme.labelMedium,
                  color: colors.onPrimary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
