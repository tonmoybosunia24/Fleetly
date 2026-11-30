import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';

/// The sticky footer bar of the reminders screen with the primary "Add A Reminder" button. Params: [onAdd]: called when the button is tapped.
class RemindersBottomBar extends StatelessWidget {
  final VoidCallback onAdd;

  const RemindersBottomBar({super.key, required this.onAdd});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Container(
      decoration: BoxDecoration(
        color: colors.background,
        border: Border(
          top: BorderSide(
            color: colors.border,
            width: AppDimensions.borderWidth1,
          ),
        ),
        boxShadow: const [
          BoxShadow(
            color: AppColors.bottomNavShadow,
            offset: Offset(0, -4),
            blurRadius: 23.5,
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxContentWidth),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: horizontalPadding,
                vertical: getHeight(AppDimensions.padding16),
              ),
              child: CustomButton(
                text: AppStrings.remindersAdd.tr,
                icon: IconPath.add,
                onPressed: onAdd,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
