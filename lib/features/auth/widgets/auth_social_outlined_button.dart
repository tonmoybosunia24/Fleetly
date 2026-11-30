import 'package:flutter/material.dart';
import 'package:fleetly/core/core.dart';

/// A full-width outlined pill button for social sign-in, with the brand icon before the label (e.g. "Continue With Google"). Params: [icon]: brand SVG from [IconPath], shown in its original colors. [iconSize]: size of the icon. [text]: the already translated label. [onTap]: called when the button is tapped.
class AuthSocialOutlinedButton extends StatelessWidget {
  final String icon;
  final double iconSize;
  final String text;
  final VoidCallback onTap;

  const AuthSocialOutlinedButton({
    super.key,
    required this.icon,
    required this.iconSize,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(getRadius(AppDimensions.radius100)),
      side: BorderSide(color: colors.border, width: AppDimensions.borderWidth1),
    );

    return Material(
      type: MaterialType.transparency,
      shape: shape,
      child: InkWell(
        onTap: onTap,
        customBorder: shape,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: getWidth(AppDimensions.padding10),
            vertical: getHeight(AppDimensions.padding15),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomSvgIcon(
                assetName: icon,
                width: getRadius(iconSize),
                height: getRadius(iconSize),
              ),
              SizedBox(width: getWidth(AppDimensions.space5)),
              Flexible(
                child: CustomText(
                  text: text,
                  style: textTheme.bodyLarge,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
