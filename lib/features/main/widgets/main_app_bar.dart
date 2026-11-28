import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/main/controller/main_controller.dart';
import 'package:fleetly/features/main/widgets/main_notification_button.dart';

/// The header shared by the tabs of the main screen: the user's photo in a primary ring, a greeting above their name, and the notification bell.
class MainAppBar extends GetView<MainController>
    implements PreferredSizeWidget {
  const MainAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(AppDimensions.appBarHeight);

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;

    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: colors.background,
      toolbarHeight: AppDimensions.appBarHeight,
      centerTitle: false,
      titleSpacing: getWidth(AppDimensions.padding20),
      title: Row(
        children: [
          // Photo
          Container(
            width: CustomAppBar.itemSize,
            height: CustomAppBar.itemSize,
            padding: const EdgeInsets.all(AppDimensions.padding2),
            decoration: BoxDecoration(
              color: colors.background,
              shape: BoxShape.circle,
              border: Border.all(
                color: colors.primary,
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
            child: ClipOval(
              child: Image.asset(ImagePath.profileAvatar, fit: BoxFit.cover),
            ),
          ),
          SizedBox(width: getWidth(AppDimensions.space6)),

          // Greeting and name
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: AppStrings.mainWelcome.tr,
                  style: textTheme.bodyLarge,
                  maxLines: 1,
                ),
                CustomText(
                  text: controller.userName,
                  style: textTheme.titleMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
      actionsPadding: EdgeInsetsDirectional.only(
        end: getWidth(AppDimensions.padding20),
      ),
      actions: [
        MainNotificationButton(
          hasUnread: controller.hasUnreadNotifications,
          onTap: () {},
        ),
      ],
    );
  }
}
