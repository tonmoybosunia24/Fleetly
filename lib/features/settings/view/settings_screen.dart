import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/settings/controller/settings_controller.dart';
import 'package:fleetly/features/settings/widgets/settings_menu_tile.dart';
import 'package:fleetly/features/settings/widgets/settings_section.dart';
import 'package:fleetly/features/settings/widgets/settings_switch.dart';
import 'package:fleetly/routes/app_routes.dart';

/// The settings tab of the main screen: the user's avatar and name, then the account, preferences, payment and support sections, and a logout button.
class SettingsScreen extends GetView<SettingsController> {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return SafeArea(
      bottom: false,
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxContentWidth),
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SizedBox(height: getHeight(AppDimensions.space30)),
                Center(
                  child: Container(
                    width: getRadius(AppDimensions.avatarSizeLarge),
                    height: getRadius(AppDimensions.avatarSizeLarge),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: colors.primary,
                        width: AppDimensions.borderWidth15,
                      ),
                      image: const DecorationImage(
                        image: AssetImage(ImagePath.profileAvatar),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: getHeight(AppDimensions.padding14)),
                CustomText(
                  text: controller.userName,
                  style: context.textTheme.headlineSmall,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: getHeight(AppDimensions.space32)),
                SettingsSection(
                  title: AppStrings.settingsAccountSettings.tr,
                  children: [
                    SettingsMenuTile(
                      icon: IconPath.account,
                      title: AppStrings.settingsMyAccount.tr,
                    ),
                    SettingsMenuTile(
                      icon: IconPath.lockOpen,
                      title: AppStrings.settingsChangePassword.tr,
                    ),
                    SettingsMenuTile(
                      icon: IconPath.notification,
                      title: AppStrings.settingsNotification.tr,
                      onTap: controller.toggleNotification,
                      trailing: Obx(
                        () => SettingsSwitch(
                          value: controller.notificationEnabled.value,
                          onChanged: controller.toggleNotification,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: getHeight(AppDimensions.space20)),
                SettingsSection(
                  title: AppStrings.settingsPreferences.tr,
                  children: [
                    Obx(
                      () => SettingsMenuTile(
                        icon: controller.themeIcon,
                        title: AppStrings.settingsTheme.tr,
                        onTap: controller.toggleTheme,
                        trailing: SettingsSwitch(
                          value: controller.darkModeSwitch.value,
                          onChanged: controller.toggleTheme,
                        ),
                      ),
                    ),
                    SettingsMenuTile(
                      icon: IconPath.global,
                      title: AppStrings.settingsLanguage.tr,
                      value: AppStrings.settingsCurrentLanguage.tr,
                      onTap: () => Get.toNamed<void>(AppRoutes.language),
                    ),
                  ],
                ),
                SizedBox(height: getHeight(AppDimensions.space20)),
                SettingsSection(
                  title: AppStrings.settingsPayment.tr,
                  children: [
                    SettingsMenuTile(
                      icon: IconPath.moneyAdd,
                      title: AppStrings.settingsUpgradePremium.tr,
                    ),
                  ],
                ),
                SizedBox(height: getHeight(AppDimensions.space20)),
                SettingsSection(
                  title: AppStrings.settingsSupport.tr,
                  children: [
                    SettingsMenuTile(
                      icon: IconPath.helpCircle,
                      title: AppStrings.settingsHelpCenter.tr,
                    ),
                    SettingsMenuTile(
                      icon: IconPath.contracts,
                      title: AppStrings.settingsTerms.tr,
                    ),
                    SettingsMenuTile(
                      icon: IconPath.info,
                      title: AppStrings.settingsPrivacy.tr,
                    ),
                  ],
                ),
                SizedBox(height: getHeight(AppDimensions.space24)),
                DecoratedBox(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      getRadius(AppDimensions.radius100),
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: AppColors.primaryShadow,
                        offset: Offset(0, 4),
                        blurRadius: 2,
                      ),
                    ],
                  ),
                  child: Obx(
                    () => CustomButton(
                      text: AppStrings.settingsLogout.tr,
                      isLoading: controller.isLoggingOut.value,
                      onPressed: controller.logout,
                    ),
                  ),
                ),
                SizedBox(height: getHeight(AppDimensions.space24)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
