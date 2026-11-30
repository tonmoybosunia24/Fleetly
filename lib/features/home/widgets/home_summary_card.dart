import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/home/model/home_dashboard.dart';
import 'package:fleetly/features/home/widgets/home_card_pill.dart';
import 'package:fleetly/features/home/widgets/home_summary_stat.dart';

/// The orange gradient card with this month's expenses, the change against last month, a link to the full report, and the month's trips, distance and fuel. Params: [overview]: the totals to show. [onFullReport]: called when "Full Report" is tapped.
class HomeSummaryCard extends StatelessWidget {
  final HomeOverview overview;
  final VoidCallback onFullReport;

  const HomeSummaryCard({
    super.key,
    required this.overview,
    required this.onFullReport,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;
    final isMore = overview.changePercent >= 0;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: getWidth(AppDimensions.padding20),
        vertical: getHeight(AppDimensions.padding18),
      ),
      decoration: BoxDecoration(
        gradient: colors.primaryGradient,
        borderRadius: BorderRadius.circular(getRadius(AppDimensions.radius20)),
        boxShadow: const [
          BoxShadow(
            color: AppColors.primaryShadow,
            offset: Offset(0, 8),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title and month
          Row(
            children: [
              Expanded(
                child: CustomText(
                  text: AppStrings.homeMonthExpenses.tr,
                  style: textTheme.bodySmall,
                  fontSize: AppDimensions.font13,
                  color: colors.onPrimaryMuted,
                ),
              ),
              HomeCardPill(text: AppFormatters.monthYear(overview.month)),
            ],
          ),
          SizedBox(height: getHeight(AppDimensions.space8)),

          // Total
          CustomText(
            text: AppFormatters.money(overview.totalExpenses),
            style: textTheme.displaySmall,
            color: colors.onPrimary,
          ),
          SizedBox(height: getHeight(AppDimensions.space8)),

          // Change against last month
          Row(
            children: [
              Transform.flip(
                flipY: !isMore,
                child: CustomSvgIcon(
                  assetName: IconPath.trendUp,
                  width: getRadius(AppDimensions.icon14),
                  height: getRadius(AppDimensions.icon14),
                  color: colors.onPrimary,
                ),
              ),
              SizedBox(width: getWidth(AppDimensions.space6)),
              Expanded(
                child: CustomText(
                  text:
                      (isMore
                              ? AppStrings.homeTrendMore
                              : AppStrings.homeTrendLess)
                          .trParams({
                            'percent': AppFormatters.decimal(
                              overview.changePercent.abs(),
                            ),
                          }),
                  style: textTheme.bodySmall,
                  color: colors.onPrimaryMuted,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(width: getWidth(AppDimensions.space6)),
              HomeCardPill(
                text: AppStrings.homeFullReport.tr,
                onTap: onFullReport,
              ),
            ],
          ),
          SizedBox(height: getHeight(AppDimensions.space8)),

          // Divider
          Container(
            width: double.infinity,
            height: AppDimensions.borderWidth1,
            color: colors.onPrimaryTint,
          ),
          SizedBox(height: getHeight(AppDimensions.space12)),

          // Trips, distance and fuel
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              HomeSummaryStat(
                label: AppStrings.homeTrips.tr,
                value: AppFormatters.number(overview.trips),
              ),
              HomeSummaryStat(
                label: AppStrings.homeDistance.tr,
                value: AppStrings.homeDistanceValue.trParams({
                  'value': AppFormatters.number(overview.distanceKm),
                }),
              ),
              HomeSummaryStat(
                label: AppStrings.homeFuel.tr,
                value: AppStrings.homeFuelValue.trParams({
                  'value': AppFormatters.number(overview.fuelLiters),
                }),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
