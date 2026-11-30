import 'package:flutter/material.dart';
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/home/widgets/home_list_card.dart';

/// The loading placeholder of the home tab, shaped like the overview, summary card, quick actions, upcoming reminders and recent expenses so nothing jumps when the data arrives.
class HomeSkeleton extends StatelessWidget {
  const HomeSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.only(
        left: horizontalPadding,
        right: horizontalPadding,
        top: getHeight(AppDimensions.space12),
        bottom: getHeight(AppDimensions.fabClearance),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Overview and vehicle filter
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              CustomSkeletonBox(
                width: AppDimensions.skeletonWidthSmall,
                height: AppDimensions.space24,
              ),
              CustomSkeletonBox(
                width: AppDimensions.skeletonWidthSmall,
                height: AppDimensions.chipHeight,
                radius: AppDimensions.radius100,
              ),
            ],
          ),
          SizedBox(height: getHeight(AppDimensions.space16)),

          // Summary card
          const _SummaryCardSkeleton(),
          SizedBox(height: getHeight(AppDimensions.space12)),

          // Quick actions
          const CustomSkeletonBox(
            width: AppDimensions.skeletonWidthSmall,
            height: AppDimensions.space20,
          ),
          SizedBox(height: getHeight(AppDimensions.space12)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (var index = 0; index < 4; index++)
                Column(
                  children: [
                    const CustomSkeletonBox(
                      width: AppDimensions.quickActionSize,
                      isCircle: true,
                    ),
                    SizedBox(height: getHeight(AppDimensions.space8)),
                    const CustomSkeletonBox(
                      width: AppDimensions.quickActionSize,
                      height: AppDimensions.space12,
                    ),
                  ],
                ),
            ],
          ),
          SizedBox(height: getHeight(AppDimensions.space24)),

          // Upcoming reminders
          const _SectionHeaderSkeleton(),
          SizedBox(height: getHeight(AppDimensions.space16)),
          const HomeListCard(
            emptyText: '',
            children: [
              _ListRowSkeleton(trailingPill: true),
              _ListRowSkeleton(trailingPill: true),
              _ListRowSkeleton(trailingPill: true),
            ],
          ),
          SizedBox(height: getHeight(AppDimensions.space24)),

          // Recent expenses
          const _SectionHeaderSkeleton(),
          SizedBox(height: getHeight(AppDimensions.space16)),
          const HomeListCard(
            emptyText: '',
            children: [
              _ListRowSkeleton(trailingPill: false),
              _ListRowSkeleton(trailingPill: false),
              _ListRowSkeleton(trailingPill: false),
            ],
          ),
        ],
      ),
    );
  }
}

/// Placeholder for [HomeSummaryCard] inside [HomeSkeleton].
class _SummaryCardSkeleton extends StatelessWidget {
  const _SummaryCardSkeleton();

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: getWidth(AppDimensions.padding20),
        vertical: getHeight(AppDimensions.padding18),
      ),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(getRadius(AppDimensions.radius20)),
        boxShadow: const [
          BoxShadow(color: AppColors.cardShadow, blurRadius: 2.15),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              CustomSkeletonBox(
                width: AppDimensions.skeletonWidthMedium,
                height: AppDimensions.space14,
              ),
              CustomSkeletonBox(
                width: AppDimensions.space64,
                height: AppDimensions.space20,
                radius: AppDimensions.radius20,
              ),
            ],
          ),
          SizedBox(height: getHeight(AppDimensions.space12)),
          const CustomSkeletonBox(
            width: AppDimensions.skeletonWidthLarge,
            height: AppDimensions.space32,
          ),
          SizedBox(height: getHeight(AppDimensions.space12)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              CustomSkeletonBox(
                width: AppDimensions.skeletonWidthMedium,
                height: AppDimensions.space14,
              ),
              CustomSkeletonBox(
                width: AppDimensions.space64,
                height: AppDimensions.space20,
                radius: AppDimensions.radius20,
              ),
            ],
          ),
          SizedBox(height: getHeight(AppDimensions.space12)),
          Container(
            width: double.infinity,
            height: AppDimensions.borderWidth1,
            color: colors.divider,
          ),
          SizedBox(height: getHeight(AppDimensions.space12)),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (var index = 0; index < 3; index++)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CustomSkeletonBox(
                      width: AppDimensions.space48,
                      height: AppDimensions.space10,
                    ),
                    SizedBox(height: getHeight(AppDimensions.space6)),
                    const CustomSkeletonBox(
                      width: AppDimensions.space64,
                      height: AppDimensions.space16,
                    ),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Placeholder for a home section title and its "See all" action.
class _SectionHeaderSkeleton extends StatelessWidget {
  const _SectionHeaderSkeleton();

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CustomSkeletonBox(
          width: AppDimensions.skeletonWidthMedium,
          height: AppDimensions.space20,
        ),
        CustomSkeletonBox(
          width: AppDimensions.space48,
          height: AppDimensions.space14,
        ),
      ],
    );
  }
}

/// Placeholder for one reminder or expense row inside [HomeListCard]. Params: [trailingPill]: shows a pill badge like a reminder row; otherwise shows two stacked lines like an expense amount.
class _ListRowSkeleton extends StatelessWidget {
  final bool trailingPill;

  const _ListRowSkeleton({required this.trailingPill});

  @override
  Widget build(BuildContext context) {
    return Row(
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
        if (trailingPill)
          const CustomSkeletonBox(
            width: AppDimensions.space64,
            height: AppDimensions.space24,
            radius: AppDimensions.radius20,
          )
        else
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const CustomSkeletonBox(
                width: AppDimensions.space48,
                height: AppDimensions.space14,
              ),
              SizedBox(height: getHeight(AppDimensions.space6)),
              const CustomSkeletonBox(
                width: AppDimensions.space32,
                height: AppDimensions.space12,
              ),
            ],
          ),
      ],
    );
  }
}
