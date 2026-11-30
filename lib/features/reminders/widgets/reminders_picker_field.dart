import 'package:flutter/material.dart';
import 'package:fleetly/core/core.dart';

/// Pill-shaped selector input with a leading icon, text and trailing down arrow. Params: [icon]: leading SVG path from [IconPath]. [text]: displayed value or hint. [isPlaceholder]: styles [text] as hint color when true. [onTap]: called when tapped.
class RemindersPickerField extends StatelessWidget {
  final String icon;
  final String text;
  final bool isPlaceholder;
  final VoidCallback onTap;

  const RemindersPickerField({
    super.key,
    required this.icon,
    required this.text,
    required this.isPlaceholder,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: getHeight(AppDimensions.inputHeight),
        padding: EdgeInsets.symmetric(
          horizontal: getWidth(AppDimensions.padding16),
        ),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(
            getRadius(AppDimensions.radius100),
          ),
          border: Border.all(
            color: colors.border,
            width: AppDimensions.borderWidth1,
          ),
        ),
        child: Row(
          children: [
            CustomSvgIcon(
              assetName: icon,
              width: getRadius(AppDimensions.icon20),
              height: getRadius(AppDimensions.icon20),
              color: colors.textHint,
            ),
            SizedBox(width: getWidth(AppDimensions.space10)),
            Expanded(
              child: CustomText(
                text: text,
                style: textTheme.bodyMedium,
                color: isPlaceholder ? colors.textHint : colors.textPrimary,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(width: getWidth(AppDimensions.space10)),
            CustomSvgIcon(
              assetName: IconPath.arrowDown,
              width: getRadius(AppDimensions.icon18),
              height: getRadius(AppDimensions.icon18),
              color: colors.textMuted,
            ),
          ],
        ),
      ),
    );
  }
}
