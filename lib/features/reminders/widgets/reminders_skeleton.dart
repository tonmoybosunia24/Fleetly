import 'package:flutter/material.dart';
import 'package:fleetly/core/core.dart';

/// The loading placeholder of the reminders screen, shaped like the filter chips and grouped reminder cards so nothing jumps when the data arrives.
class RemindersSkeleton extends StatelessWidget {
  const RemindersSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Filter chips
        Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: Row(
            children: [
              const CustomSkeletonBox(
                width: AppDimensions.space48,
                height: AppDimensions.chipHeight,
                radius: AppDimensions.radius100,
              ),
              SizedBox(width: getWidth(AppDimensions.space8)),
              for (var index = 0; index < 3; index++) ...[
                if (index > 0) SizedBox(width: getWidth(AppDimensions.space8)),
                const Expanded(
                  child: CustomSkeletonBox(
                    height: AppDimensions.chipHeight,
                    radius: AppDimensions.radius100,
                  ),
                ),
              ],
            ],
          ),
        ),
        SizedBox(height: getHeight(AppDimensions.space20)),

        // Two reminder group cards
        Expanded(
          child: SingleChildScrollView(
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.only(
              left: horizontalPadding,
              right: horizontalPadding,
              bottom: getHeight(AppDimensions.space24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _ReminderGroupSkeleton(rowCount: 3),
                SizedBox(height: getHeight(AppDimensions.space24)),
                const _ReminderGroupSkeleton(rowCount: 2),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// Placeholder for one reminder group heading and white card inside [RemindersSkeleton]. Params: [rowCount]: number of rows inside the card.
class _ReminderGroupSkeleton extends StatelessWidget {
  final int rowCount;

  const _ReminderGroupSkeleton({required this.rowCount});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const CustomSkeletonBox(
          width: AppDimensions.skeletonWidthSmall,
          height: AppDimensions.space20,
        ),
        SizedBox(height: getHeight(AppDimensions.space16)),
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: getWidth(AppDimensions.padding20),
            vertical: getHeight(AppDimensions.padding20),
          ),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(
              getRadius(AppDimensions.radius20),
            ),
            boxShadow: const [
              BoxShadow(color: AppColors.cardShadow, blurRadius: 2.15),
            ],
          ),
          child: Column(
            children: [
              for (var index = 0; index < rowCount; index++) ...[
                if (index > 0)
                  Divider(
                    height: getHeight(AppDimensions.space32),
                    thickness: AppDimensions.borderWidth1,
                    color: colors.divider,
                  ),
                Row(
                  children: [
                    const CustomSkeletonBox(
                      width: AppDimensions.iconContainerSize,
                      isCircle: true,
                    ),
                    SizedBox(width: getWidth(AppDimensions.space8)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const CustomSkeletonBox(
                            width: AppDimensions.skeletonWidthMedium,
                            height: AppDimensions.space14,
                          ),
                          SizedBox(height: getHeight(AppDimensions.space6)),
                          const CustomSkeletonBox(
                            width: AppDimensions.skeletonWidthSmall,
                            height: AppDimensions.space12,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: getWidth(AppDimensions.space8)),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const CustomSkeletonBox(
                          width: AppDimensions.space64,
                          height: AppDimensions.space20,
                          radius: AppDimensions.radius20,
                        ),
                        SizedBox(height: getHeight(AppDimensions.space4)),
                        const CustomSkeletonBox(
                          width: AppDimensions.space64,
                          height: AppDimensions.space12,
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
