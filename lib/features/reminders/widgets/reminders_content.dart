import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/reminders/controller/reminders_controller.dart';
import 'package:fleetly/features/reminders/model/reminders_reminder.dart';
import 'package:fleetly/features/reminders/widgets/reminders_filter_chips.dart';
import 'package:fleetly/features/reminders/widgets/reminders_section_card.dart';

/// The loaded reminders body: filter chips at the top and grouped Overdue, Due Soon and Upcoming cards below, with pull-to-refresh.
class RemindersContent extends GetView<RemindersController> {
  const RemindersContent({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const RemindersFilterChips(),
        SizedBox(height: getHeight(AppDimensions.space16)),
        Expanded(
          child: RefreshIndicator(
            onRefresh: controller.fetchData,
            child: Obx(() {
              final groups = [
                (
                  AppStrings.remindersFilterOverdue,
                  controller.itemsFor(ReminderStatus.overdue),
                ),
                (
                  AppStrings.remindersFilterDueSoon,
                  controller.itemsFor(ReminderStatus.dueSoon),
                ),
                (
                  AppStrings.remindersFilterUpcoming,
                  controller.itemsFor(ReminderStatus.upcoming),
                ),
              ].where((group) => group.$2.isNotEmpty).toList();

              return ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.only(
                  top: getHeight(AppDimensions.space4),
                  bottom: getHeight(AppDimensions.space24),
                ),
                children: [
                  if (groups.isEmpty)
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: horizontalPadding,
                        vertical: getHeight(AppDimensions.space40),
                      ),
                      child: CustomText(
                        text: AppStrings.remindersEmptyFilter.tr,
                        style: textTheme.bodyMedium,
                        color: colors.textMuted,
                        textAlign: TextAlign.center,
                      ),
                    )
                  else
                    for (var index = 0; index < groups.length; index++) ...[
                      if (index > 0)
                        SizedBox(height: getHeight(AppDimensions.space24)),
                      RemindersSectionCard(
                        title: groups[index].$1.tr,
                        items: groups[index].$2,
                      ),
                    ],
                ],
              );
            }),
          ),
        ),
      ],
    );
  }
}
