import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/reminders/controller/reminders_controller.dart';
import 'package:fleetly/features/reminders/widgets/reminders_add_sheet.dart';
import 'package:fleetly/features/reminders/widgets/reminders_bottom_bar.dart';
import 'package:fleetly/features/reminders/widgets/reminders_content.dart';
import 'package:fleetly/features/reminders/widgets/reminders_skeleton.dart';

/// Displays all vehicle and driver renewal reminders grouped by Overdue, Due Soon and Upcoming, with status filtering and an Add A Reminder footer.
class RemindersScreen extends GetView<RemindersController> {
  const RemindersScreen({super.key});

  // Opens the Add A Reminder modal bottom sheet.
  void _openAddSheet(BuildContext context) {
    controller.prepareAddSheet();
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => const RemindersAddSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: CustomAppBar(
        title: AppStrings.remindersTitle.tr,
        centerTitle: true,
        plainBackButton: true,
        showBottomBorder: false,
      ),
      bottomNavigationBar: RemindersBottomBar(
        onAdd: () => _openAddSheet(context),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxContentWidth),
          child: Obx(
            () => CustomStateView(
              state: controller.state.value,
              isRetrying: controller.isLoading.value,
              errorMessage: controller.errorMessage.value,
              onRetry: controller.fetchData,
              loadingChild: const RemindersSkeleton(),
              loadingLabel: AppStrings.remindersLoading.tr,
              emptyTitle: AppStrings.remindersEmptyTitle.tr,
              emptyMessage: AppStrings.remindersEmptyMessage.tr,
              child: const RemindersContent(),
            ),
          ),
        ),
      ),
    );
  }
}
