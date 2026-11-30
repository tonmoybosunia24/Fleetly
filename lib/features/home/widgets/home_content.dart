import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/home/controller/home_controller.dart';
import 'package:fleetly/features/home/widgets/home_expense_tile.dart';
import 'package:fleetly/features/home/widgets/home_list_card.dart';
import 'package:fleetly/features/home/widgets/home_quick_action.dart';
import 'package:fleetly/features/home/widgets/home_reminder_tile.dart';
import 'package:fleetly/features/home/widgets/home_section_header.dart';
import 'package:fleetly/features/home/widgets/home_summary_card.dart';
import 'package:fleetly/features/home/widgets/home_vehicle_filter.dart';
import 'package:fleetly/routes/app_routes.dart';

/// The loaded home tab: the overview with the vehicle filter and summary card, quick actions, upcoming reminders and recent expenses, with pull-to-refresh. Buttons that open screens not built yet do nothing for now.
class HomeContent extends GetView<HomeController> {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;

    return RefreshIndicator(
      onRefresh: controller.fetchData,
      child: Obx(() {
        final dashboard = controller.dashboard.value;
        if (dashboard == null) return const SizedBox.shrink();

        return ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: EdgeInsets.only(
            left: horizontalPadding,
            right: horizontalPadding,
            top: getHeight(AppDimensions.space12),
            bottom: getHeight(AppDimensions.fabClearance),
          ),
          children: [
            // Overview and vehicle filter
            Row(
              children: [
                Expanded(
                  child: CustomText(
                    text: AppStrings.homeOverview.tr,
                    style: textTheme.titleLarge,
                  ),
                ),
                const HomeVehicleFilter(),
              ],
            ),
            SizedBox(height: getHeight(AppDimensions.space16)),
            HomeSummaryCard(overview: dashboard.overview, onFullReport: () {}),
            SizedBox(height: getHeight(AppDimensions.space12)),

            // Quick actions
            HomeSectionHeader(title: AppStrings.homeQuickActions.tr),
            SizedBox(height: getHeight(AppDimensions.space12)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HomeQuickAction(
                  icon: IconPath.route,
                  label: AppStrings.homeStartTrip.tr,
                  isPrimary: true,
                  onTap: () {},
                ),
                HomeQuickAction(
                  icon: IconPath.moneyBag,
                  label: AppStrings.homeAddExpense.tr,
                  onTap: () {},
                ),
                HomeQuickAction(
                  icon: IconPath.car,
                  label: AppStrings.homeAddVehicle.tr,
                  onTap: () {},
                ),
                HomeQuickAction(
                  icon: IconPath.account,
                  label: AppStrings.homeAddDriver.tr,
                  onTap: () {},
                ),
              ],
            ),
            SizedBox(height: getHeight(AppDimensions.space24)),

            // Upcoming reminders
            HomeSectionHeader(
              title: AppStrings.homeUpcomingReminders.tr,
              onSeeAll: () => Get.toNamed(AppRoutes.reminders),
            ),
            SizedBox(height: getHeight(AppDimensions.space16)),
            HomeListCard(
              emptyText: AppStrings.homeNoReminders.tr,
              children: [
                for (final document in dashboard.reminders)
                  HomeReminderTile(document: document),
              ],
            ),
            SizedBox(height: getHeight(AppDimensions.space24)),

            // Recent expenses
            HomeSectionHeader(
              title: AppStrings.homeRecentExpenses.tr,
              onSeeAll: () {},
            ),
            SizedBox(height: getHeight(AppDimensions.space16)),
            HomeListCard(
              emptyText: AppStrings.homeNoExpenses.tr,
              children: [
                for (final expense in dashboard.recentExpenses)
                  HomeExpenseTile(expense: expense),
              ],
            ),
          ],
        );
      }),
    );
  }
}
