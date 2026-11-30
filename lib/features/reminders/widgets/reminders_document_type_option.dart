import 'package:flutter/material.dart';
import 'package:fleetly/core/core.dart';

/// One selectable document type card inside [RemindersDocumentTypeGrid]. Params: [label]: already translated type label. [icon]: SVG path from [IconPath]. [iconColor]: accent tint of [icon]. [iconSoftColor]: soft circular background behind [icon]. [isSelected]: highlights the card border and shows a check icon. [onTap]: called when tapped.
class RemindersDocumentTypeOption extends StatelessWidget {
  final String label;
  final String icon;
  final Color iconColor;
  final Color iconSoftColor;
  final bool isSelected;
  final VoidCallback onTap;

  const RemindersDocumentTypeOption({
    super.key,
    required this.label,
    required this.icon,
    required this.iconColor,
    required this.iconSoftColor,
    required this.isSelected,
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
        padding: EdgeInsets.all(getRadius(AppDimensions.padding12)),
        decoration: BoxDecoration(
          color: isSelected ? colors.primarySoft : colors.surface,
          borderRadius: BorderRadius.circular(
            getRadius(AppDimensions.radius16),
          ),
          border: Border.all(
            color: isSelected ? colors.primary : colors.border,
            width: isSelected
                ? AppDimensions.borderWidth15
                : AppDimensions.borderWidth1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: getRadius(AppDimensions.iconContainerSmall),
              height: getRadius(AppDimensions.iconContainerSmall),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: iconSoftColor,
                shape: BoxShape.circle,
              ),
              child: CustomSvgIcon(
                assetName: icon,
                width: getRadius(AppDimensions.icon18),
                height: getRadius(AppDimensions.icon18),
                color: iconColor,
              ),
            ),
            SizedBox(width: getWidth(AppDimensions.space10)),
            Expanded(
              child: CustomText(
                text: label,
                style: isSelected
                    ? textTheme.labelMedium
                    : textTheme.bodyMedium,
                color: colors.textPrimary,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (isSelected) ...[
              SizedBox(width: getWidth(AppDimensions.space4)),
              CustomSvgIcon(
                assetName: IconPath.checkmarkCircle,
                width: getRadius(AppDimensions.icon18),
                height: getRadius(AppDimensions.icon18),
                color: colors.primary,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
