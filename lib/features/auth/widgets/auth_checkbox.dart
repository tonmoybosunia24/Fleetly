import 'package:flutter/material.dart';
import 'package:fleetly/core/core.dart';

/// A small primary checkbox with a label, used for "Remember me" and the terms agreement. The whole row is tappable. Params: [value]: whether it is checked. [label]: the already translated label. [onTap]: called when the row is tapped. [hasError]: draws the empty box in the error color. Defaults to false.
class AuthCheckbox extends StatelessWidget {
  final bool value;
  final String label;
  final VoidCallback onTap;
  final bool hasError;

  const AuthCheckbox({
    super.key,
    required this.value,
    required this.label,
    required this.onTap,
    this.hasError = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          value
              ? CustomSvgIcon(
                  assetName: IconPath.checkboxChecked,
                  width: getRadius(AppDimensions.icon16),
                  height: getRadius(AppDimensions.icon16),
                )
              : Container(
                  width: getRadius(AppDimensions.icon16),
                  height: getRadius(AppDimensions.icon16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      getRadius(AppDimensions.radius4),
                    ),
                    border: Border.all(
                      color: hasError ? colors.error : colors.primary,
                      width: AppDimensions.borderWidth1,
                    ),
                  ),
                ),
          SizedBox(width: getWidth(AppDimensions.space8)),
          Flexible(
            child: CustomText(text: label, style: textTheme.bodyMedium),
          ),
        ],
      ),
    );
  }
}
