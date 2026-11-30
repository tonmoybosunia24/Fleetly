import 'package:flutter/material.dart';
import 'package:fleetly/core/core.dart';

/// The eye button at the end of a password field that shows or hides the password. Params: [isHidden]: whether the password is currently hidden. [onTap]: called when the button is tapped.
class AuthPasswordToggle extends StatelessWidget {
  final bool isHidden;
  final VoidCallback onTap;

  const AuthPasswordToggle({
    super.key,
    required this.isHidden,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: CustomSvgIcon(
        assetName: isHidden ? IconPath.eyeOff : IconPath.eye,
        width: getRadius(AppDimensions.icon20),
        height: getRadius(AppDimensions.icon20),
        color: colors.textHint,
      ),
    );
  }
}
