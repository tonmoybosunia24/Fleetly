/// Centralized design tokens for padding, radii, font sizes, icon sizes, component sizes, stroke widths and spacing. Values are raw doubles. Scale them in the UI with `getWidth`, `getHeight`, `getSp` or `getRadius`.
class AppDimensions {
  // Private constructor to prevent instantiation
  AppDimensions._();

  // Standard padding and margin values used across the UI.
  static const double padding2 = 2.0;
  static const double padding3 = 3.0;
  static const double padding4 = 4.0;
  static const double padding6 = 6.0;
  static const double padding7 = 7.0;
  static const double padding8 = 8.0;
  static const double padding10 = 10.0;
  static const double padding12 = 12.0;
  static const double padding14 = 14.0;
  static const double padding15 = 15.0;
  static const double padding16 = 16.0;
  static const double padding18 = 18.0;
  static const double padding20 = 20.0;
  static const double padding24 = 24.0;
  static const double padding28 = 28.0;
  static const double padding30 = 30.0;
  static const double padding32 = 32.0;
  static const double padding40 = 40.0;
  static const double padding48 = 48.0;

  // Standard border radius values: 14 photos, 16 tiles, 20 cards and badges, 28 bottom sheets, 30 inputs, 100 pills and buttons.
  static const double radius2 = 2.0;
  static const double radius4 = 4.0;
  static const double radius8 = 8.0;
  static const double radius10 = 10.0;
  static const double radius12 = 12.0;
  static const double radius14 = 14.0;
  static const double radius16 = 16.0;
  static const double radius20 = 20.0;
  static const double radius28 = 28.0;
  static const double radius30 = 30.0;
  static const double radius40 = 40.0;
  static const double radius100 = 100.0;

  // Standard typography font sizes used across text styles.
  static const double font11 = 11.0;
  static const double font12 = 12.0;
  static const double font13 = 13.0;
  static const double font14 = 14.0;
  static const double font15 = 15.0;
  static const double font16 = 16.0;
  static const double font17 = 17.0;
  static const double font18 = 18.0;
  static const double font20 = 20.0;
  static const double font24 = 24.0;
  static const double font28 = 28.0;
  static const double font30 = 30.0;
  static const double font33 = 33.0;
  static const double font40 = 40.0;
  static const double font46 = 46.0;

  // Letter spacing for large light titles (-2% of 46).
  static const double letterSpacingDisplay = -0.92;

  // Standard icon sizes for buttons, inputs, and navigation items.
  static const double icon12 = 12.0;
  static const double icon14 = 14.0;
  static const double icon16 = 16.0;
  static const double icon18 = 18.0;
  static const double icon20 = 20.0;
  static const double icon22 = 22.0;
  static const double icon24 = 24.0;
  static const double icon30 = 30.0;
  static const double icon32 = 32.0;
  static const double icon40 = 40.0;
  static const double icon44 = 44.0;

  // Fixed dimensions for common UI components (buttons, inputs, avatars, nav bar).
  static const double buttonHeight = 50.0;
  static const double inputHeight = 52.0;
  static const double iconButtonSize = 50.0;
  static const double iconContainerSize = 40.0;
  static const double notificationDotSize = 7.0;
  static const double iconContainerSmall = 36.0;
  static const double iconChipSize = 22.0;
  static const double quickActionSize = 58.0;
  static const double statusDotSize = 6.0;
  static const double sheetHandleWidth = 40.0;
  static const double sheetHandleHeight = 4.0;
  static const double toggleWidth = 52.0;
  static const double toggleHeight = 26.0;
  static const double toggleKnobSize = 20.0;
  static const double chipHeight = 40.0;
  static const double floatingCardMaxWidth = 320.0;
  static const double calendarDialogWidth = 356.0;
  static const double calendarDialogHeight = 420.0;
  static const double appBarHeight = 64.0;
  static const double appBarActionSize = 50.0;
  static const double switchWidth = 36.0;
  static const double switchPadding = 1.0;
  static const double avatarSize = 70.0;
  static const double avatarSizeLarge = 100.0;
  static const double vehicleThumbWidth = 96.0;
  static const double vehicleThumbHeight = 92.0;
  static const double feedMaxWidth = 500.0;
  static const double logoSizeLarge = 200.0;
  static const double logoSizeMedium = 120.0;
  static const double logoMarkSize = 76.0;
  static const double bottomNavBarHeight = 81.0;

  // Decorative circles on the splash screen: a small one near the top end, a large one off the bottom start.
  static const double splashCircleSmall = 90.0;
  static const double splashCircleSmallTop = 150.0;
  static const double splashCircleSmallEnd = 22.0;
  static const double splashCircleLarge = 320.0;
  static const double splashCircleLargeStart = -130.0;
  static const double splashCircleLargeBottom = 37.0;

  // Onboarding artwork: a design-size canvas (scaled as a whole to fit the screen) with the illustration and its bubbles placed inside.
  static const double onboardingArtWidth = 412.0;
  static const double onboardingArtHeight = 500.0;
  static const double onboardingIllustrationWidth = 363.0;
  static const double onboardingIllustrationHeight = 228.0;

  // Welcome screen illustration (square).
  static const double welcomeIllustrationSize = 300.0;

  // One round digit box of the OTP code input.
  static const double otpBoxSize = 50.0;

  // Home: the vehicle filter menu, the dot between meta texts, and the room left under the list for the floating button.
  static const double vehicleMenuWidth = 220.0;
  static const double vehicleMenuPhotoSize = 28.0;
  static const double metaDotSize = 3.0;
  static const double fabClearance = 24.0;

  // Page indicator dots: small round dots, the active one stretched into a pill.
  static const double pageDotSize = 6.0;
  static const double pageDotActiveWidth = 17.0;

  // Standard border stroke widths for outlines, dividers, and focused inputs.
  static const double borderWidth05 = 0.5;
  static const double borderWidth1 = 1.0;
  static const double borderWidth15 = 1.5;
  static const double borderWidth2 = 2.0;
  static const double borderWidth3 = 3.0;

  // Predefined widths for skeleton shimmer loading placeholders.
  static const double skeletonWidthLarge = 200.0;
  static const double skeletonWidthMedium = 150.0;
  static const double skeletonWidthSmall = 100.0;

  // Standard spacing values for gaps between widgets: 5 icon to text in meta rows, 12 between cards, 14 between meta groups, 20 between form fields.
  static const double space2 = 2.0;
  static const double space3 = 3.0;
  static const double space4 = 4.0;
  static const double space5 = 5.0;
  static const double space6 = 6.0;
  static const double space8 = 8.0;
  static const double space10 = 10.0;
  static const double space12 = 12.0;
  static const double space14 = 14.0;
  static const double space16 = 16.0;
  static const double space18 = 18.0;
  static const double space20 = 20.0;
  static const double space24 = 24.0;
  static const double space30 = 30.0;
  static const double space32 = 32.0;
  static const double space40 = 40.0;
  static const double space48 = 48.0;
  static const double space64 = 64.0;
}
