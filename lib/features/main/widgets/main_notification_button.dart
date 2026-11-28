import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';

/// The round bell button in the main header, with a small primary dot when there are unread notifications. Params: [hasUnread]: shows the unread dot. [onTap]: called when the button is tapped.
class MainNotificationButton extends StatelessWidget {
  final bool hasUnread;
  final VoidCallback onTap;

  const MainNotificationButton({
    super.key,
    required this.hasUnread,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Semantics(
      button: true,
      label: AppStrings.navNotifications.tr,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: SizedBox.square(
          dimension: CustomAppBar.itemSize,
          child: Stack(
            fit: StackFit.expand,
            children: [
              DecoratedBox(
                decoration: BoxDecoration(
                  color: colors.background,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: colors.border,
                    width: AppDimensions.borderWidth1,
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: AppColors.avatarShadow,
                      offset: Offset(0, 2),
                      blurRadius: 4,
                    ),
                  ],
                ),
                child: Center(
                  child: CustomSvgIcon(
                    assetName: IconPath.notification,
                    width: getRadius(AppDimensions.icon24),
                    height: getRadius(AppDimensions.icon24),
                    color: colors.textPrimary,
                  ),
                ),
              ),
              if (hasUnread)
                PositionedDirectional(
                  top: getRadius(AppDimensions.padding2),
                  end: getRadius(AppDimensions.padding8),
                  child: Container(
                    width: getRadius(AppDimensions.notificationDotSize),
                    height: getRadius(AppDimensions.notificationDotSize),
                    decoration: BoxDecoration(
                      color: colors.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
