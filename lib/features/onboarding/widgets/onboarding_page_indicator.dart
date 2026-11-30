import 'package:flutter/material.dart';
import 'package:fleetly/core/core.dart';

/// Dot indicator for the onboarding pages: small border-colored dots, the active one stretched into a primary pill. Params: [count]: number of pages. [currentIndex]: index of the active page.
class OnboardingPageIndicator extends StatelessWidget {
  final int count;
  final int currentIndex;

  const OnboardingPageIndicator({
    super.key,
    required this.count,
    required this.currentIndex,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var index = 0; index < count; index++) ...[
          if (index > 0) SizedBox(width: getWidth(AppDimensions.space5)),
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            width: getRadius(
              index == currentIndex
                  ? AppDimensions.pageDotActiveWidth
                  : AppDimensions.pageDotSize,
            ),
            height: getRadius(AppDimensions.pageDotSize),
            decoration: BoxDecoration(
              color: index == currentIndex ? colors.primary : colors.border,
              borderRadius: BorderRadius.circular(
                getRadius(AppDimensions.radius100),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
