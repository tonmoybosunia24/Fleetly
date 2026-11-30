import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fleetly/core/core.dart';

/// The one-time code input: a row of round digit boxes over an invisible number field that holds the code, so typing, deleting and SMS/email autofill work like a normal field. Filled boxes get a primary border. Params: [controller]: holds the entered code. [length]: number of digits. [hasError]: draws the empty boxes in the error color.
class AuthOtpInput extends StatelessWidget {
  final TextEditingController controller;
  final int length;
  final bool hasError;

  const AuthOtpInput({
    super.key,
    required this.controller,
    required this.length,
    this.hasError = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;

    // Codes always read left to right, also in Arabic.
    return Directionality(
      textDirection: TextDirection.ltr,
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Stack(
          children: [
            // Digit boxes
            ValueListenableBuilder<TextEditingValue>(
              valueListenable: controller,
              builder: (context, value, _) => Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  for (var index = 0; index < length; index++) ...[
                    if (index > 0)
                      SizedBox(width: getWidth(AppDimensions.space8)),
                    Container(
                      width: getRadius(AppDimensions.otpBoxSize),
                      height: getRadius(AppDimensions.otpBoxSize),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: colors.background,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: index < value.text.length
                              ? colors.primary
                              : hasError
                              ? colors.error
                              : colors.border,
                          width: AppDimensions.borderWidth1,
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: AppColors.avatarShadow,
                            offset: Offset(0, 4),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: CustomText(
                        text: index < value.text.length
                            ? value.text[index]
                            : '0',
                        style: textTheme.titleMedium,
                        color: index < value.text.length
                            ? colors.textPrimary
                            : colors.textHint,
                      ),
                    ),
                  ],
                ],
              ),
            ),

            // Invisible field on top of the boxes: receives taps, the keyboard and autofill.
            Positioned.fill(
              child: Opacity(
                opacity: 0,
                child: TextField(
                  controller: controller,
                  autofocus: true,
                  keyboardType: TextInputType.number,
                  maxLength: length,
                  showCursor: false,
                  enableInteractiveSelection: false,
                  autofillHints: const [AutofillHints.oneTimeCode],
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: const InputDecoration(
                    counterText: '',
                    filled: false,
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
