import 'package:flutter/material.dart';
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/reminders/model/reminders_reminder.dart';
import 'package:fleetly/features/reminders/widgets/reminders_tile.dart';

/// A status group of reminders: a section title above a white rounded card listing its [RemindersTile] rows separated by thin dividers. Params: [title]: the already translated group heading. [items]: reminders belonging to this group.
class RemindersSectionCard extends StatelessWidget {
  final String title;
  final List<Reminder> items;

  const RemindersSectionCard({
    super.key,
    required this.title,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: title,
            style: textTheme.titleMedium,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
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
                for (var index = 0; index < items.length; index++) ...[
                  if (index > 0)
                    Divider(
                      height: getHeight(AppDimensions.space32),
                      thickness: AppDimensions.borderWidth1,
                      color: colors.divider,
                    ),
                  RemindersTile(reminder: items[index]),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
