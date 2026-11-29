import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/onboarding/model/onboarding_item.dart';

/// The content of a single onboarding page: the illustration among soft primary bubbles, scaled to fill the available space, followed by a title and a description. Params: [item]: the artwork and texts of this page.
class OnboardingPageContent extends StatelessWidget {
  final OnboardingItem item;

  const OnboardingPageContent({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;

    return Column(
      children: [
        // Artwork: laid out at design size, then scaled as a whole so the bubbles keep their places around the illustration.
        Expanded(
          child: Center(
            child: FittedBox(
              child: SizedBox(
                width: AppDimensions.onboardingArtWidth,
                height: AppDimensions.onboardingArtHeight,
                child: Stack(
                  children: [
                    for (final (left, top, size) in item.bubbles)
                      Positioned(
                        left: left,
                        top: top,
                        child: Container(
                          width: size,
                          height: size,
                          decoration: BoxDecoration(
                            color: colors.primarySoft,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    Positioned(
                      left:
                          (AppDimensions.onboardingArtWidth -
                              AppDimensions.onboardingIllustrationWidth) /
                          2,
                      top: item.illustrationTop,
                      child: CustomSvgIcon(
                        assetName: item.image,
                        width: AppDimensions.onboardingIllustrationWidth,
                        height: AppDimensions.onboardingIllustrationHeight,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),

        // Title and description
        Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: Column(
            children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                child: CustomText(
                  text: item.title.tr,
                  style: textTheme.displayLarge,
                  maxLines: 1,
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: getHeight(AppDimensions.space10)),
              CustomText(
                text: item.description.tr,
                style: textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
