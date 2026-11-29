/// Data for a single onboarding page. Params: [image]: illustration asset path from [IllustrationPath]. [title]: translation key from [AppStrings]. [description]: translation key from [AppStrings]. [illustrationTop]: top of the illustration on the artwork canvas. [bubbles]: the soft decorative circles behind the illustration, as (left, top, size) on the artwork canvas (`AppDimensions.onboardingArtWidth` × `onboardingArtHeight`).
class OnboardingItem {
  final String image;
  final String title;
  final String description;
  final double illustrationTop;
  final List<(double left, double top, double size)> bubbles;

  const OnboardingItem({
    required this.image,
    required this.title,
    required this.description,
    required this.illustrationTop,
    required this.bubbles,
  });
}
