import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';

/// Header row for reminder modal bottom sheets with a title, subtitle and round close button. Params: [title]: the already translated sheet title. [subtitle]: the already translated subtitle below [title].
class RemindersSheetHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const RemindersSheetHeader({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: title,
                style: textTheme.headlineLarge,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: getHeight(AppDimensions.space3)),
              CustomText(
                text: subtitle,
                style: textTheme.bodyMedium,
                color: colors.textMuted,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        SizedBox(width: getWidth(AppDimensions.space12)),
        GestureDetector(
          onTap: () => Get.back<void>(),
          behavior: HitTestBehavior.opaque,
          child: Container(
            width: getRadius(AppDimensions.iconContainerSize),
            height: getRadius(AppDimensions.iconContainerSize),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colors.background,
              shape: BoxShape.circle,
            ),
            child: CustomSvgIcon(
              assetName: IconPath.close,
              width: getRadius(AppDimensions.icon20),
              height: getRadius(AppDimensions.icon20),
              color: colors.textPrimary,
            ),
          ),
        ),
      ],
    );
  }
}
