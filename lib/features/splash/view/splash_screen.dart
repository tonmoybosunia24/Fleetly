import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/splash/controller/splash_controller.dart';

/// The splash screen on the brand gradient: the steering wheel logo, the app name and tagline, a dotted loader and the app version, shown while [SplashController] runs the startup work.
class SplashScreen extends GetView<SplashController> {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: AppTheme.systemOverlayStyle(Theme.of(context).brightness).copyWith(
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        body: DecoratedBox(
          decoration: BoxDecoration(gradient: colors.splashGradient),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Decorative circles
              PositionedDirectional(
                top: getHeight(AppDimensions.splashCircleSmallTop),
                end: getWidth(AppDimensions.splashCircleSmallEnd),
                child: Container(
                  width: getRadius(AppDimensions.splashCircleSmall),
                  height: getRadius(AppDimensions.splashCircleSmall),
                  decoration: BoxDecoration(
                    color: colors.onPrimaryOverlay,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              PositionedDirectional(
                start: getWidth(AppDimensions.splashCircleLargeStart),
                bottom: getHeight(AppDimensions.splashCircleLargeBottom),
                child: Container(
                  width: getRadius(AppDimensions.splashCircleLarge),
                  height: getRadius(AppDimensions.splashCircleLarge),
                  decoration: BoxDecoration(
                    color: colors.onPrimaryOverlay,
                    shape: BoxShape.circle,
                  ),
                ),
              ),

              SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                  child: Column(
                    children: [
                      // The logo block sits a little above the middle, as in the design.
                      const Spacer(flex: 4),

                      // Logo, name and tagline
                      CustomSvgIcon(
                        assetName: IconPath.logoMark,
                        width: getRadius(AppDimensions.logoMarkSize),
                        height: getRadius(AppDimensions.logoMarkSize),
                        color: colors.onPrimary,
                      ),
                      SizedBox(height: getHeight(AppDimensions.space32)),
                      CustomText(
                        text: AppStrings.splashTitle.tr,
                        style: textTheme.displayLarge?.copyWith(
                          letterSpacing: AppDimensions.letterSpacingDisplay,
                        ),
                        fontSize: AppDimensions.font46,
                        fontWeight: FontWeight.w300,
                        color: colors.onPrimary,
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: getHeight(AppDimensions.space2)),
                      CustomText(
                        text: AppStrings.splashTagline.tr,
                        style: textTheme.bodyMedium,
                        color: colors.onPrimaryMuted,
                        textAlign: TextAlign.center,
                      ),

                      const Spacer(flex: 3),

                      // Loader and version
                      CustomLoader(
                        icon: IconPath.loaderDots,
                        size: AppDimensions.icon44,
                        color: colors.onPrimary,
                      ),
                      SizedBox(height: getHeight(AppDimensions.space48)),
                      Obx(
                        () => CustomText(
                          text: controller.appVersion.value.isEmpty
                              ? ''
                              : AppStrings.splashVersion.trParams({
                                  'version': controller.appVersion.value,
                                }),
                          style: textTheme.bodySmall,
                          color: colors.onPrimarySubtle,
                          textAlign: TextAlign.center,
                        ),
                      ),
                      SizedBox(height: getHeight(AppDimensions.space16)),
                    ],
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
