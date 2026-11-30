import 'package:calendar_date_picker2/calendar_date_picker2.dart';
import 'package:flutter/material.dart';
import 'package:fleetly/core/core.dart';

/// Styled calendar dialog helper using `calendar_date_picker2` matched to the app theme.
class RemindersDatePicker {
  // Private constructor to prevent instantiation.
  RemindersDatePicker._();

  // Opens a themed calendar picker dialog and returns the selected date, or null on cancel.
  static Future<DateTime?> show(
    BuildContext context, {
    DateTime? initialDate,
  }) async {
    final now = DateTime.now();
    final colors = context.appColors;
    final textTheme = context.textTheme;
    final localizations = MaterialLocalizations.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final seedDate = initialDate ?? now.add(const Duration(days: 30));

    final picked = await showCalendarDatePicker2Dialog(
      context: context,
      dialogSize: Size(
        getWidth(AppDimensions.calendarDialogWidth),
        getHeight(AppDimensions.calendarDialogHeight),
      ),
      borderRadius: BorderRadius.circular(getRadius(AppDimensions.radius28)),
      dialogBackgroundColor: colors.elevatedSurface,
      barrierColor: colors.scrim,
      value: [seedDate],
      config: CalendarDatePicker2WithActionButtonsConfig(
        calendarType: CalendarDatePicker2Type.single,
        firstDate: DateTime(now.year - 5),
        lastDate: DateTime(now.year + 15),
        currentDate: DateUtils.dateOnly(now),
        centerAlignModePicker: true,
        selectedDayHighlightColor: colors.primary,
        daySplashColor: colors.primarySoft,
        dayBorderRadius: BorderRadius.circular(
          getRadius(AppDimensions.radius12),
        ),
        yearBorderRadius: BorderRadius.circular(
          getRadius(AppDimensions.radius12),
        ),
        monthBorderRadius: BorderRadius.circular(
          getRadius(AppDimensions.radius12),
        ),
        controlsTextStyle: textTheme.titleMedium?.copyWith(
          color: colors.textPrimary,
          fontSize: getSp(AppDimensions.font16),
          fontWeight: FontWeight.w600,
        ),
        weekdayLabelTextStyle: textTheme.labelSmall?.copyWith(
          color: colors.textMuted,
          fontSize: getSp(AppDimensions.font12),
          fontWeight: FontWeight.w500,
        ),
        dayTextStyle: textTheme.bodyMedium?.copyWith(
          color: colors.textPrimary,
          fontSize: getSp(AppDimensions.font14),
        ),
        disabledDayTextStyle: textTheme.bodyMedium?.copyWith(
          color: colors.textHint,
          fontSize: getSp(AppDimensions.font14),
        ),
        selectedDayTextStyle: textTheme.labelMedium?.copyWith(
          color: colors.onPrimary,
          fontSize: getSp(AppDimensions.font14),
          fontWeight: FontWeight.w600,
        ),
        todayTextStyle: textTheme.labelMedium?.copyWith(
          color: colors.primary,
          fontSize: getSp(AppDimensions.font14),
          fontWeight: FontWeight.w600,
        ),
        yearTextStyle: textTheme.bodyMedium?.copyWith(
          color: colors.textPrimary,
          fontSize: getSp(AppDimensions.font14),
        ),
        selectedYearTextStyle: textTheme.labelMedium?.copyWith(
          color: colors.onPrimary,
          fontSize: getSp(AppDimensions.font14),
          fontWeight: FontWeight.w600,
        ),
        disabledYearTextStyle: textTheme.bodyMedium?.copyWith(
          color: colors.textHint,
          fontSize: getSp(AppDimensions.font14),
        ),
        monthTextStyle: textTheme.bodyMedium?.copyWith(
          color: colors.textPrimary,
          fontSize: getSp(AppDimensions.font14),
        ),
        selectedMonthTextStyle: textTheme.labelMedium?.copyWith(
          color: colors.onPrimary,
          fontSize: getSp(AppDimensions.font14),
          fontWeight: FontWeight.w600,
        ),
        disabledMonthTextStyle: textTheme.bodyMedium?.copyWith(
          color: colors.textHint,
          fontSize: getSp(AppDimensions.font14),
        ),
        customModePickerIcon: Padding(
          padding: EdgeInsetsDirectional.only(
            start: getWidth(AppDimensions.space4),
          ),
          child: CustomSvgIcon(
            assetName: IconPath.arrowDown,
            width: getRadius(AppDimensions.icon16),
            height: getRadius(AppDimensions.icon16),
            color: colors.textMuted,
          ),
        ),
        lastMonthIcon: Container(
          width: getRadius(AppDimensions.icon32),
          height: getRadius(AppDimensions.icon32),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: colors.surfaceVariant,
            shape: BoxShape.circle,
          ),
          child: Transform.flip(
            flipX: isRtl,
            child: CustomSvgIcon(
              assetName: IconPath.backArrow,
              width: getRadius(AppDimensions.icon16),
              height: getRadius(AppDimensions.icon16),
              color: colors.textPrimary,
            ),
          ),
        ),
        nextMonthIcon: Container(
          width: getRadius(AppDimensions.icon32),
          height: getRadius(AppDimensions.icon32),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: colors.surfaceVariant,
            shape: BoxShape.circle,
          ),
          child: Transform.flip(
            flipX: isRtl,
            child: CustomSvgIcon(
              assetName: IconPath.arrowRight,
              width: getRadius(AppDimensions.icon16),
              height: getRadius(AppDimensions.icon16),
              color: colors.textPrimary,
            ),
          ),
        ),
        gapBetweenCalendarAndButtons: getHeight(AppDimensions.space10),
        buttonPadding: EdgeInsets.zero,
        cancelButton: Container(
          padding: EdgeInsets.symmetric(
            horizontal: getWidth(AppDimensions.padding16),
            vertical: getHeight(AppDimensions.padding10),
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(
              getRadius(AppDimensions.radius100),
            ),
            border: Border.all(
              color: colors.border,
              width: AppDimensions.borderWidth1,
            ),
          ),
          child: CustomText(
            text: localizations.cancelButtonLabel,
            style: textTheme.labelMedium,
            color: colors.textSecondary,
          ),
        ),
        okButton: Padding(
          padding: EdgeInsetsDirectional.only(
            end: getWidth(AppDimensions.padding16),
          ),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: getWidth(AppDimensions.padding24),
              vertical: getHeight(AppDimensions.padding10),
            ),
            decoration: BoxDecoration(
              color: colors.primary,
              borderRadius: BorderRadius.circular(
                getRadius(AppDimensions.radius100),
              ),
            ),
            child: CustomText(
              text: localizations.okButtonLabel,
              style: textTheme.labelMedium,
              color: colors.onPrimary,
            ),
          ),
        ),
      ),
    );
    if (picked == null || picked.isEmpty) return null;
    return picked.first;
  }
}
