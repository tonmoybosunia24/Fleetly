import 'package:flutter/material.dart';
import 'package:fleetly/core/core.dart';

/// A white rounded card holding rows separated by thin lines, or a short message when there are no rows. Params: [children]: the rows. [emptyText]: the already translated text shown when [children] is empty.
class HomeListCard extends StatelessWidget {
  final List<Widget> children;
  final String emptyText;

  const HomeListCard({
    super.key,
    required this.children,
    required this.emptyText,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: getWidth(AppDimensions.padding20),
        vertical: getHeight(AppDimensions.padding20),
      ),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(getRadius(AppDimensions.radius20)),
        boxShadow: const [
          BoxShadow(color: AppColors.cardShadow, blurRadius: 2.15),
        ],
      ),
      child: children.isEmpty
          ? CustomText(
              text: emptyText,
              style: textTheme.bodyMedium,
              textAlign: TextAlign.center,
            )
          : Column(
              children: [
                for (var index = 0; index < children.length; index++) ...[
                  if (index > 0)
                    Divider(
                      height: getHeight(AppDimensions.space32),
                      thickness: AppDimensions.borderWidth1,
                      color: colors.divider,
                    ),
                  children[index],
                ],
              ],
            ),
    );
  }
}
