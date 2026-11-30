import 'package:flutter/material.dart';
import 'package:fleetly/core/utils/app_dimensions.dart';
import 'package:fleetly/core/widgets/custom_svg_icon.dart';
import 'package:fleetly/core/utils/extensions.dart';
import 'package:fleetly/core/utils/app_size_class.dart';

/// A form text field with optional validation, password obscuring and icons. Icons sit 20px from the field edge with an 8px gap to the text. Params: [controller]: holds the entered text. [hintText]: the already translated placeholder. [isPassword]: obscures the entered text. Defaults to false. [keyboardType]: keyboard to show. Defaults to [TextInputType.text]. [validator]: returns an error message for invalid input, or null when valid. [prefixIcon]: SVG path from [IconPath] shown on the start side, hint-colored and primary while the field is focused. [suffixIcon]: widget on the end side of the field. [isBorderless]: removes the border and background, for fields placed inside their own container. Defaults to false. [onChanged]: called whenever the entered text changes.
class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final bool isPassword;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final String? prefixIcon;
  final Widget? suffixIcon;
  final bool isBorderless;
  final ValueChanged<String>? onChanged;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.prefixIcon,
    this.suffixIcon,
    this.isBorderless = false,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final border = isBorderless ? InputBorder.none : null;

    return TextFormField(
      controller: controller,
      obscureText: isPassword,
      keyboardType: keyboardType,
      validator: validator,
      onChanged: onChanged,
      style: TextStyle(
        fontSize: getSp(AppDimensions.font14),
        color: colors.textPrimary,
      ),
      decoration: InputDecoration(
        hintText: hintText,
        filled: isBorderless ? false : null,
        border: border,
        enabledBorder: border,
        focusedBorder: border,
        errorBorder: border,
        focusedErrorBorder: border,
        hintStyle: TextStyle(
          color: colors.textHint,
          fontSize: getSp(AppDimensions.font14),
        ),
        prefixIconColor: WidgetStateColor.resolveWith(
          (states) => states.contains(WidgetState.focused)
              ? colors.primary
              : colors.textHint,
        ),
        prefixIcon: prefixIcon == null
            ? null
            : Padding(
                padding: EdgeInsetsDirectional.only(
                  start: getWidth(AppDimensions.padding20),
                  end: getWidth(AppDimensions.space8),
                ),
                child: Builder(
                  builder: (context) => CustomSvgIcon(
                    assetName: prefixIcon!,
                    width: getRadius(AppDimensions.icon20),
                    height: getRadius(AppDimensions.icon20),
                    color: IconTheme.of(context).color,
                  ),
                ),
              ),
        prefixIconConstraints: const BoxConstraints(),
        suffixIcon: suffixIcon == null
            ? null
            : Padding(
                padding: EdgeInsetsDirectional.only(
                  start: getWidth(AppDimensions.space8),
                  end: getWidth(AppDimensions.padding20),
                ),
                child: suffixIcon,
              ),
        suffixIconConstraints: const BoxConstraints(),
        contentPadding: EdgeInsetsDirectional.only(
          start: prefixIcon == null && !isBorderless
              ? getWidth(AppDimensions.padding20)
              : 0,
          end: suffixIcon == null && !isBorderless
              ? getWidth(AppDimensions.padding20)
              : 0,
          top: getHeight(
            isBorderless ? AppDimensions.padding12 : AppDimensions.padding16,
          ),
          bottom: getHeight(
            isBorderless ? AppDimensions.padding12 : AppDimensions.padding16,
          ),
        ),
      ),
    );
  }
}
