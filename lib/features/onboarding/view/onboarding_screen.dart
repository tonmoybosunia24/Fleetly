import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/onboarding/controller/onboarding_controller.dart';
import 'package:fleetly/features/onboarding/widgets/onboarding_page_content.dart';
import 'package:fleetly/features/onboarding/widgets/onboarding_page_indicator.dart';

/// The onboarding screen: three swipeable intro pages (illustration, title, description), a page indicator and a Next button that finishes onboarding on the last page.
class OnboardingScreen extends GetView<OnboardingController> {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxContentWidth),
            child: Column(
              children: [
                Expanded(
                  child: PageView.builder(
                    controller: controller.pageController,
                    itemCount: controller.items.length,
                    onPageChanged: controller.onPageChanged,
                    itemBuilder: (_, index) =>
                        OnboardingPageContent(item: controller.items[index]),
                  ),
                ),
                SizedBox(height: getHeight(AppDimensions.space18)),

                // Indicator
                Obx(
                  () => OnboardingPageIndicator(
                    count: controller.items.length,
                    currentIndex: controller.currentPage.value,
                  ),
                ),
                SizedBox(height: getHeight(AppDimensions.space20)),

                // Next
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                  child: CustomButton(
                    text: AppStrings.onboardingNext.tr,
                    trailingIcon: IconPath.arrowRight,
                    onPressed: controller.next,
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
