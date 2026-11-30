import 'package:flutter/material.dart';
import 'package:fleetly/core/core.dart';

/// A full-width primary button with a soft primary shadow, a loading state and optional SVG icons before and after the label. Params: [text]: the already translated label. [onPressed]: called when the button is tapped. [isLoading]: shows a spinner and disables the button. Defaults to false. [color]: background color. Defaults to the theme's primary color. [textColor]: color of the label, icons and spinner. Defaults to the theme's onPrimary color. [icon]: SVG path from [IconPath] shown before the label. [trailingIcon]: SVG path from [IconPath] shown after the label, mirrored in right-to-left languages (e.g. [IconPath.arrowRight]). [borderRadius]: corner radius. Defaults to [AppDimensions.radius100].
class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isLoading;
  final Color? color;
  final Color? textColor;
  final String? icon;
  final String? trailingIcon;
  final double? borderRadius;

  const CustomButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
    this.color,
    this.textColor,
    this.icon,
    this.trailingIcon,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;
    final foreground = textColor ?? colors.onPrimary;

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(
          getRadius(borderRadius ?? AppDimensions.radius100),
        ),
        boxShadow: const [
          BoxShadow(
            color: AppColors.primaryShadow,
            offset: Offset(0, 4),
            blurRadius: 2,
          ),
        ],
      ),
      child: SizedBox(
        width: double.infinity,
        height: getHeight(AppDimensions.buttonHeight),
        child: ElevatedButton(
          onPressed: isLoading ? null : onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: color ?? colors.primary,
            foregroundColor: foreground,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(
                getRadius(borderRadius ?? AppDimensions.radius100),
              ),
            ),
          ),
          child: isLoading
              ? SizedBox(
                  height: getRadius(AppDimensions.icon24),
                  width: getRadius(AppDimensions.icon24),
                  child: CircularProgressIndicator(
                    color: foreground,
                    strokeWidth: AppDimensions.borderWidth2,
                  ),
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (icon != null) ...[
                      CustomSvgIcon(
                        assetName: icon!,
                        width: getRadius(AppDimensions.icon20),
                        height: getRadius(AppDimensions.icon20),
                        color: foreground,
                      ),
                      SizedBox(width: getWidth(AppDimensions.space8)),
                    ],
                    Flexible(
                      child: CustomText(
                        text: text,
                        style: textTheme.labelLarge,
                        color: foreground,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (trailingIcon != null) ...[
                      SizedBox(width: getWidth(AppDimensions.space8)),
                      Transform.flip(
                        flipX: Directionality.of(context) == TextDirection.rtl,
                        child: CustomSvgIcon(
                          assetName: trailingIcon!,
                          width: getRadius(AppDimensions.icon20),
                          height: getRadius(AppDimensions.icon20),
                          color: foreground,
                        ),
                      ),
                    ],
                  ],
                ),
        ),
      ),
    );
  }
}
