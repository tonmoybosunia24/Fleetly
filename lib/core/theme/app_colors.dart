import 'package:flutter/material.dart';

/// Raw color constants of the application. Widgets should use the semantic colors of the active theme instead, through `context.appColors` (see [AppColorScheme]).
class AppColors {
  // Common utility colors.
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color transparent = Color(0x00000000);

  // The light and dark theme's primary colors.
  static const Color primaryLight = Color(0xFFFA4A0C);
  static const Color primaryDark = Color(0xFFFF6D3A);

  // The light and dark theme's foreground color on primary surfaces (buttons, badges).
  static const Color onPrimaryLight = Color(0xFFFFFFFF);
  static const Color onPrimaryDark = Color(0xFFFFFFFF);

  // White text and shapes on primary or gradient backgrounds (splash, summary cards): 85% for secondary text, 70% for small print, 10% for decorative circles.
  static const Color onPrimaryMuted = Color(0xD9FFFFFF);
  static const Color onPrimarySubtle = Color(0xB3FFFFFF);
  static const Color onPrimaryOverlay = Color(0x1AFFFFFF);
  static const Color onPrimaryTint = Color(
    0x4DFFFFFF,
  ); // 30%: pills and dividers on primary

  // The light and dark theme's primary variant colors.
  static const Color primaryVariantLight = Color(0xFFD93B04);
  static const Color primaryVariantDark = Color(0xFFFA4A0C);

  // The light and dark theme's secondary colors.
  static const Color secondaryLight = Color(0xFF1BAC4B);
  static const Color secondaryDark = Color(0xFF34C759);

  // The light and dark theme's secondary variant colors.
  static const Color secondaryVariantLight = Color(0xFF263238);
  static const Color secondaryVariantDark = Color(0xFF37474F);

  // The light and dark theme's background colors.
  static const Color backgroundLight = Color(0xFFF5F5F5);
  static const Color backgroundDark = Color(0xFF0F1117);

  // The light and dark theme's surface colors (cards, sheets, inputs on cards).
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color surfaceDark = Color(0xFF1A1D2B);

  // The light and dark theme's surface variant colors (grey boxes inside white cards and sheets).
  static const Color surfaceVariantLight = Color(0xFFF5F5F5);
  static const Color surfaceVariantDark = Color(0xFF252838);

  // The light and dark theme's elevated surface colors (dialogs, bottom sheets, elevated cards).
  static const Color elevatedSurfaceLight = Color(0xFFFEFEFD);
  static const Color elevatedSurfaceDark = Color(0xFF21253A);

  // The light and dark theme's app bar colors.
  static const Color appBarLight = Color(0xFFF5F5F5);
  static const Color appBarDark = Color(0xFF1A1D2B);

  // The light and dark theme's border colors.
  static const Color borderLight = Color(0xFFE0E0E0);
  static const Color borderDark = Color(0xFF363946);

  // The light and dark theme's outline colors (skeletons, image placeholders).
  static const Color outlineLight = Color(0xFFE2E2E2);
  static const Color outlineDark = Color(0xFF323955);

  // The light and dark theme's divider colors. Same as the border, for the lines inside cards.
  static const Color dividerLight = Color(0xFFE0E0E0);
  static const Color dividerDark = Color(0xFF2A2E45);

  // The light and dark theme's primary text colors.
  static const Color textPrimaryLight = Color(0xFF090A1C);
  static const Color textPrimaryDark = Color(0xFFF5F5F5);

  // The light and dark theme's secondary text colors.
  static const Color textSecondaryLight = Color(0xFF616161);
  static const Color textSecondaryDark = Color(0xFFA0A4B8);

  // The light and dark theme's muted text colors (meta rows, subtitles).
  static const Color textMutedLight = Color(0xFF7E7D7D);
  static const Color textMutedDark = Color(0xFF8A8E9E);

  // The light and dark theme's hint text colors.
  static const Color textHintLight = Color(0xFF9E9E9E);
  static const Color textHintDark = Color(0xFF6E7285);

  // The light and dark theme's success status colors.
  static const Color successLight = Color(0xFF34C759);
  static const Color successDark = Color(0xFF30D158);

  // The light and dark theme's warning status colors.
  static const Color warningLight = Color(0xFFFFCC00);
  static const Color warningDark = Color(0xFFFFD600);

  // The light and dark theme's error status colors.
  static const Color errorLight = Color(0xFFFF383C);
  static const Color errorDark = Color(0xFFFF4245);

  // The light and dark theme's info status colors.
  static const Color infoLight = Color(0xFF0088FF);
  static const Color infoDark = Color(0xFF0091FF);

  // The light and dark theme's indigo accent colors (categories such as maintenance or others).
  static const Color indigoLight = Color(0xFF6155F5);
  static const Color indigoDark = Color(0xFF6D7CFF);

  // The light and dark theme's teal accent colors (registration renewal and similar items).
  static const Color tealLight = Color(0xFF14B8A6);
  static const Color tealDark = Color(0xFF2DD4BF);

  // The soft backgrounds behind a colored icon, badge or pill: the accent at 20% (primary at 10%).
  static const Color primarySoftLight = Color(0x1AFA4A0C);
  static const Color primarySoftDark = Color(0x26FF6D3A);
  static const Color successSoftLight = Color(0x3334C759);
  static const Color successSoftDark = Color(0x3330D158);
  static const Color warningSoftLight = Color(0x33FFCC00);
  static const Color warningSoftDark = Color(0x33FFD600);
  static const Color errorSoftLight = Color(0x33FF383C);
  static const Color errorSoftDark = Color(0x33FF4245);
  static const Color infoSoftLight = Color(0x330088FF);
  static const Color infoSoftDark = Color(0x330091FF);
  static const Color indigoSoftLight = Color(0x336155F5);
  static const Color indigoSoftDark = Color(0x336D7CFF);
  static const Color tealSoftLight = Color(0x3314B8A6);
  static const Color tealSoftDark = Color(0x332DD4BF);

  // The light and dark theme's overlay colors.
  static const Color overlayLight = Color(0x1AFA4A0C); // primary 10%
  static const Color overlayDark = Color(0x1AFF6D3A); // primary 10%

  // The light and dark theme's scrim colors for modals and barriers.
  static const Color scrimLight = Color(0x73000000);
  static const Color scrimDark = Color(0xA6000000);

  // The shadow colors for buttons, cards, badges and bottom navigation.
  static const Color primaryShadow = Color(
    0x1AFA4A0C,
  ); // 0px 4px 2px rgba(250, 74, 12, 0.1): primary buttons
  static const Color fabShadow = Color(
    0x59FA4A0C,
  ); // 0px 6px 16px rgba(250, 74, 12, 0.35): floating action buttons
  static const Color cardShadow = Color(
    0x1A100E0E,
  ); // 0px 0px 2.15px rgba(16, 14, 14, 0.1): white cards
  static const Color cardShadowDark = Color(0x73000000); // rgba(0, 0, 0, 0.45)
  static const Color avatarShadow = Color(
    0x26000000,
  ); // 0px 2px 4px rgba(0, 0, 0, 0.15): avatar ring, social buttons
  static const Color badgeShadow = Color(
    0x1F000000,
  ); // 0px 2px 3px rgba(0, 0, 0, 0.12): status badge on a photo
  static const Color bottomNavShadow = Color(
    0x0F989292,
  ); // 0px -4px 23.5px rgba(152, 146, 146, 0.06)

  // The primary linear gradient of summary cards, left to right.
  static const LinearGradient primaryGradientLight = LinearGradient(
    colors: [Color(0xFFFA4A0D), Color(0xFFFB7B3E)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  // The dark theme's primary linear gradient, left to right.
  static const LinearGradient primaryGradientDark = LinearGradient(
    colors: [Color(0xFFFA4A0C), Color(0xFFFF7B45)],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  // The full-screen brand gradient of the splash screen, from the top-left to the bottom-right.
  static const LinearGradient splashGradient = LinearGradient(
    colors: [Color(0xFFFA4A0C), Color(0xFFFF8033)],
    stops: [0, 0.775],
    begin: Alignment(-0.64, -0.77),
    end: Alignment(0.64, 0.77),
  );
}

/// The semantic colors of a theme, available through `context.appColors` or `Theme.of(context).extension<AppColorScheme>()`. Use [AppColorScheme.light] or [AppColorScheme.dark]. Each field is one named color role of the theme; each `*Soft` field is the 10-20% tint of its accent used behind icons, badges and pills.
@immutable
class AppColorScheme extends ThemeExtension<AppColorScheme> {
  final Color primary;
  final Color onPrimary;
  final Color onPrimaryMuted;
  final Color onPrimarySubtle;
  final Color onPrimaryOverlay;
  final Color onPrimaryTint;
  final Color primaryVariant;
  final Color primarySoft;
  final Color secondary;
  final Color secondaryVariant;
  final Color background;
  final Color surface;
  final Color surfaceVariant;
  final Color elevatedSurface;
  final Color appBar;
  final Color border;
  final Color outline;
  final Color divider;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color textHint;
  final Color success;
  final Color successSoft;
  final Color warning;
  final Color warningSoft;
  final Color error;
  final Color errorSoft;
  final Color info;
  final Color infoSoft;
  final Color indigo;
  final Color indigoSoft;
  final Color teal;
  final Color tealSoft;
  final Color overlay;
  final Color scrim;
  final LinearGradient primaryGradient;
  final LinearGradient splashGradient;

  // Creates an instance of AppColorScheme with the required semantic colors.
  const AppColorScheme({
    required this.primary,
    required this.onPrimary,
    required this.onPrimaryMuted,
    required this.onPrimarySubtle,
    required this.onPrimaryOverlay,
    required this.onPrimaryTint,
    required this.primaryVariant,
    required this.primarySoft,
    required this.secondary,
    required this.secondaryVariant,
    required this.background,
    required this.surface,
    required this.surfaceVariant,
    required this.elevatedSurface,
    required this.appBar,
    required this.border,
    required this.outline,
    required this.divider,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.textHint,
    required this.success,
    required this.successSoft,
    required this.warning,
    required this.warningSoft,
    required this.error,
    required this.errorSoft,
    required this.info,
    required this.infoSoft,
    required this.indigo,
    required this.indigoSoft,
    required this.teal,
    required this.tealSoft,
    required this.overlay,
    required this.scrim,
    required this.primaryGradient,
    required this.splashGradient,
  });

  // The semantic color scheme configuration for the light theme.
  static const AppColorScheme light = AppColorScheme(
    primary: AppColors.primaryLight,
    onPrimary: AppColors.onPrimaryLight,
    onPrimaryMuted: AppColors.onPrimaryMuted,
    onPrimarySubtle: AppColors.onPrimarySubtle,
    onPrimaryOverlay: AppColors.onPrimaryOverlay,
    onPrimaryTint: AppColors.onPrimaryTint,
    primaryVariant: AppColors.primaryVariantLight,
    primarySoft: AppColors.primarySoftLight,
    secondary: AppColors.secondaryLight,
    secondaryVariant: AppColors.secondaryVariantLight,
    background: AppColors.backgroundLight,
    surface: AppColors.surfaceLight,
    surfaceVariant: AppColors.surfaceVariantLight,
    elevatedSurface: AppColors.elevatedSurfaceLight,
    appBar: AppColors.appBarLight,
    border: AppColors.borderLight,
    outline: AppColors.outlineLight,
    divider: AppColors.dividerLight,
    textPrimary: AppColors.textPrimaryLight,
    textSecondary: AppColors.textSecondaryLight,
    textMuted: AppColors.textMutedLight,
    textHint: AppColors.textHintLight,
    success: AppColors.successLight,
    successSoft: AppColors.successSoftLight,
    warning: AppColors.warningLight,
    warningSoft: AppColors.warningSoftLight,
    error: AppColors.errorLight,
    errorSoft: AppColors.errorSoftLight,
    info: AppColors.infoLight,
    infoSoft: AppColors.infoSoftLight,
    indigo: AppColors.indigoLight,
    indigoSoft: AppColors.indigoSoftLight,
    teal: AppColors.tealLight,
    tealSoft: AppColors.tealSoftLight,
    overlay: AppColors.overlayLight,
    scrim: AppColors.scrimLight,
    primaryGradient: AppColors.primaryGradientLight,
    splashGradient: AppColors.splashGradient,
  );

  // The semantic color scheme configuration for the dark theme.
  static const AppColorScheme dark = AppColorScheme(
    primary: AppColors.primaryDark,
    onPrimary: AppColors.onPrimaryDark,
    onPrimaryMuted: AppColors.onPrimaryMuted,
    onPrimarySubtle: AppColors.onPrimarySubtle,
    onPrimaryOverlay: AppColors.onPrimaryOverlay,
    onPrimaryTint: AppColors.onPrimaryTint,
    primaryVariant: AppColors.primaryVariantDark,
    primarySoft: AppColors.primarySoftDark,
    secondary: AppColors.secondaryDark,
    secondaryVariant: AppColors.secondaryVariantDark,
    background: AppColors.backgroundDark,
    surface: AppColors.surfaceDark,
    surfaceVariant: AppColors.surfaceVariantDark,
    elevatedSurface: AppColors.elevatedSurfaceDark,
    appBar: AppColors.appBarDark,
    border: AppColors.borderDark,
    outline: AppColors.outlineDark,
    divider: AppColors.dividerDark,
    textPrimary: AppColors.textPrimaryDark,
    textSecondary: AppColors.textSecondaryDark,
    textMuted: AppColors.textMutedDark,
    textHint: AppColors.textHintDark,
    success: AppColors.successDark,
    successSoft: AppColors.successSoftDark,
    warning: AppColors.warningDark,
    warningSoft: AppColors.warningSoftDark,
    error: AppColors.errorDark,
    errorSoft: AppColors.errorSoftDark,
    info: AppColors.infoDark,
    infoSoft: AppColors.infoSoftDark,
    indigo: AppColors.indigoDark,
    indigoSoft: AppColors.indigoSoftDark,
    teal: AppColors.tealDark,
    tealSoft: AppColors.tealSoftDark,
    overlay: AppColors.overlayDark,
    scrim: AppColors.scrimDark,
    primaryGradient: AppColors.primaryGradientDark,
    splashGradient: AppColors.splashGradient,
  );

  // Creates a copy of this AppColorScheme with the given fields replaced by new values.
  @override
  AppColorScheme copyWith({
    Color? primary,
    Color? onPrimary,
    Color? onPrimaryMuted,
    Color? onPrimarySubtle,
    Color? onPrimaryOverlay,
    Color? onPrimaryTint,
    Color? primaryVariant,
    Color? primarySoft,
    Color? secondary,
    Color? secondaryVariant,
    Color? background,
    Color? surface,
    Color? surfaceVariant,
    Color? elevatedSurface,
    Color? appBar,
    Color? border,
    Color? outline,
    Color? divider,
    Color? textPrimary,
    Color? textSecondary,
    Color? textMuted,
    Color? textHint,
    Color? success,
    Color? successSoft,
    Color? warning,
    Color? warningSoft,
    Color? error,
    Color? errorSoft,
    Color? info,
    Color? infoSoft,
    Color? indigo,
    Color? indigoSoft,
    Color? teal,
    Color? tealSoft,
    Color? overlay,
    Color? scrim,
    LinearGradient? primaryGradient,
    LinearGradient? splashGradient,
  }) {
    return AppColorScheme(
      primary: primary ?? this.primary,
      onPrimary: onPrimary ?? this.onPrimary,
      onPrimaryMuted: onPrimaryMuted ?? this.onPrimaryMuted,
      onPrimarySubtle: onPrimarySubtle ?? this.onPrimarySubtle,
      onPrimaryOverlay: onPrimaryOverlay ?? this.onPrimaryOverlay,
      onPrimaryTint: onPrimaryTint ?? this.onPrimaryTint,
      primaryVariant: primaryVariant ?? this.primaryVariant,
      primarySoft: primarySoft ?? this.primarySoft,
      secondary: secondary ?? this.secondary,
      secondaryVariant: secondaryVariant ?? this.secondaryVariant,
      background: background ?? this.background,
      surface: surface ?? this.surface,
      surfaceVariant: surfaceVariant ?? this.surfaceVariant,
      elevatedSurface: elevatedSurface ?? this.elevatedSurface,
      appBar: appBar ?? this.appBar,
      border: border ?? this.border,
      outline: outline ?? this.outline,
      divider: divider ?? this.divider,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      textMuted: textMuted ?? this.textMuted,
      textHint: textHint ?? this.textHint,
      success: success ?? this.success,
      successSoft: successSoft ?? this.successSoft,
      warning: warning ?? this.warning,
      warningSoft: warningSoft ?? this.warningSoft,
      error: error ?? this.error,
      errorSoft: errorSoft ?? this.errorSoft,
      info: info ?? this.info,
      infoSoft: infoSoft ?? this.infoSoft,
      indigo: indigo ?? this.indigo,
      indigoSoft: indigoSoft ?? this.indigoSoft,
      teal: teal ?? this.teal,
      tealSoft: tealSoft ?? this.tealSoft,
      overlay: overlay ?? this.overlay,
      scrim: scrim ?? this.scrim,
      primaryGradient: primaryGradient ?? this.primaryGradient,
      splashGradient: splashGradient ?? this.splashGradient,
    );
  }

  // Linearly interpolates between two AppColorScheme instances during theme transitions.
  @override
  AppColorScheme lerp(AppColorScheme? other, double t) {
    if (other is! AppColorScheme) return this;
    return AppColorScheme(
      primary: Color.lerp(primary, other.primary, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      onPrimaryMuted: Color.lerp(onPrimaryMuted, other.onPrimaryMuted, t)!,
      onPrimarySubtle: Color.lerp(onPrimarySubtle, other.onPrimarySubtle, t)!,
      onPrimaryOverlay: Color.lerp(
        onPrimaryOverlay,
        other.onPrimaryOverlay,
        t,
      )!,
      onPrimaryTint: Color.lerp(onPrimaryTint, other.onPrimaryTint, t)!,
      primaryVariant: Color.lerp(primaryVariant, other.primaryVariant, t)!,
      primarySoft: Color.lerp(primarySoft, other.primarySoft, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      secondaryVariant: Color.lerp(
        secondaryVariant,
        other.secondaryVariant,
        t,
      )!,
      background: Color.lerp(background, other.background, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceVariant: Color.lerp(surfaceVariant, other.surfaceVariant, t)!,
      elevatedSurface: Color.lerp(elevatedSurface, other.elevatedSurface, t)!,
      appBar: Color.lerp(appBar, other.appBar, t)!,
      border: Color.lerp(border, other.border, t)!,
      outline: Color.lerp(outline, other.outline, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      textMuted: Color.lerp(textMuted, other.textMuted, t)!,
      textHint: Color.lerp(textHint, other.textHint, t)!,
      success: Color.lerp(success, other.success, t)!,
      successSoft: Color.lerp(successSoft, other.successSoft, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      warningSoft: Color.lerp(warningSoft, other.warningSoft, t)!,
      error: Color.lerp(error, other.error, t)!,
      errorSoft: Color.lerp(errorSoft, other.errorSoft, t)!,
      info: Color.lerp(info, other.info, t)!,
      infoSoft: Color.lerp(infoSoft, other.infoSoft, t)!,
      indigo: Color.lerp(indigo, other.indigo, t)!,
      indigoSoft: Color.lerp(indigoSoft, other.indigoSoft, t)!,
      teal: Color.lerp(teal, other.teal, t)!,
      tealSoft: Color.lerp(tealSoft, other.tealSoft, t)!,
      overlay: Color.lerp(overlay, other.overlay, t)!,
      scrim: Color.lerp(scrim, other.scrim, t)!,
      primaryGradient: t < 0.5 ? primaryGradient : other.primaryGradient,
      splashGradient: t < 0.5 ? splashGradient : other.splashGradient,
    );
  }
}
