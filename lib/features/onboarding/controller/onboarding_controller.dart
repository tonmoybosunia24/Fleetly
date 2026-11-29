import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/onboarding/model/onboarding_item.dart';
import 'package:fleetly/routes/app_routes.dart';

/// Manages the onboarding flow: the three pages, the current page and remembering when onboarding is finished.
class OnboardingController extends GetxController {
  final StorageService _storage = Get.find<StorageService>();

  // Controls the onboarding PageView.
  final PageController pageController = PageController();

  // Duration of the slide animation when tapping "Next".
  static const Duration _pageAnimationDuration = Duration(milliseconds: 350);

  // The onboarding pages. Positions are design pixels on the artwork canvas, which scales as a whole.
  final List<OnboardingItem> items = const [
    OnboardingItem(
      image: IllustrationPath.onboarding1,
      title: AppStrings.onboardingTitle1,
      description: AppStrings.onboardingDesc1,
      illustrationTop: 159,
      bubbles: [
        (23, 72, 50),
        (172, 97, 40),
        (104, 46, 21),
        (274, 32, 50),
        (178, 7, 50),
        (330, 109, 50),
        (49, 387, 41),
        (117, 450, 44),
        (327, 430, 40),
        (199, 379, 33),
        (230, 453, 17),
      ],
    ),
    OnboardingItem(
      image: IllustrationPath.onboarding2,
      title: AppStrings.onboardingTitle2,
      description: AppStrings.onboardingDesc2,
      illustrationTop: 153,
      bubbles: [
        (61, 87, 32),
        (129, 114, 32),
        (216, 106, 21),
        (265, 30, 33),
        (123, 22, 50),
        (335, 109, 40),
        (49, 387, 34),
        (117, 450, 26),
        (320, 411, 52),
        (199, 379, 32),
        (230, 453, 17),
      ],
    ),
    OnboardingItem(
      image: IllustrationPath.onboarding3,
      title: AppStrings.onboardingTitle3,
      description: AppStrings.onboardingDesc3,
      illustrationTop: 166,
      bubbles: [
        (31, 22, 25),
        (61, 87, 32),
        (34, 110, 32),
        (216, 106, 21),
        (276, 92, 21),
        (265, 30, 33),
        (123, 22, 50),
        (119, 117, 50),
        (335, 109, 40),
        (49, 387, 34),
        (117, 450, 26),
        (132, 404, 26),
        (320, 411, 52),
        (199, 379, 32),
        (250, 411, 32),
        (230, 453, 17),
      ],
    ),
  ];

  // Index of the page currently shown.
  final RxInt currentPage = 0.obs;

  bool get isLastPage => currentPage.value == items.length - 1;

  void onPageChanged(int index) => currentPage.value = index;

  // Goes to the next page, or finishes onboarding on the last page.
  void next() {
    if (isLastPage) {
      complete();
      return;
    }
    pageController.nextPage(
      duration: _pageAnimationDuration,
      curve: Curves.easeInOut,
    );
  }

  // Remembers that onboarding is done and moves to the auth flow. Opens login until the welcome screen exists.
  Future<void> complete() async {
    await _storage.setOnboarded();
    if (isClosed) return;
    Get.offAllNamed(AppRoutes.login);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
