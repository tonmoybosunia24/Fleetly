import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/reminders/controller/reminders_controller.dart';
import 'package:fleetly/features/reminders/model/reminders_reminder.dart';

/// Horizontal row of status filter chips (All, Overdue, Due Soon, Upcoming) at the top of the reminders screen.
class RemindersFilterChips extends GetView<RemindersController> {
  const RemindersFilterChips({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;

    final options = [
      (ReminderFilter.all, AppStrings.remindersFilterAll),
      (ReminderFilter.overdue, AppStrings.remindersFilterOverdue),
      (ReminderFilter.dueSoon, AppStrings.remindersFilterDueSoon),
      (ReminderFilter.upcoming, AppStrings.remindersFilterUpcoming),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: Obx(() {
        final active = controller.selectedFilter.value;

        return Row(
          children: [
            for (var index = 0; index < options.length; index++) ...[
              if (index > 0) SizedBox(width: getWidth(AppDimensions.space8)),
              GestureDetector(
                onTap: () => controller.selectFilter(options[index].$1),
                behavior: HitTestBehavior.opaque,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: getWidth(AppDimensions.padding16),
                    vertical: getHeight(AppDimensions.padding8),
                  ),
                  decoration: BoxDecoration(
                    color: active == options[index].$1
                        ? colors.primary
                        : colors.surface,
                    borderRadius: BorderRadius.circular(
                      getRadius(AppDimensions.radius100),
                    ),
                    border: active == options[index].$1
                        ? null
                        : Border.all(
                            color: colors.border,
                            width: AppDimensions.borderWidth1,
                          ),
                  ),
                  child: CustomText(
                    text: options[index].$2.tr,
                    style: textTheme.bodySmall,
                    fontSize: AppDimensions.font13,
                    color: active == options[index].$1
                        ? colors.onPrimary
                        : colors.textMuted,
                  ),
                ),
              ),
            ],
          ],
        );
      }),
    );
  }
}
