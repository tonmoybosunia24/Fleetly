import 'package:flutter/material.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import 'package:fleetly/core/core.dart';
import 'package:fleetly/features/expenses/model/expenses_expense.dart';
import 'package:fleetly/features/home/widgets/home_icon_badge.dart';

/// One recent expense: the category's colored icon and name, the vehicle and time, and the amount with how it was paid. Params: [expense]: the expense to show.
class HomeExpenseTile extends StatelessWidget {
  final Expense expense;

  const HomeExpenseTile({super.key, required this.expense});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final textTheme = context.textTheme;

    final (icon, color, softColor, title) = switch (expense.category) {
      ExpenseCategory.fine => (
        IconPath.moneyBag,
        colors.error,
        colors.errorSoft,
        AppStrings.expenseFine,
      ),
      ExpenseCategory.washing => (
        IconPath.clean,
        colors.info,
        colors.infoSoft,
        AppStrings.expenseWashing,
      ),
      ExpenseCategory.parking => (
        IconPath.parkingCircle,
        colors.success,
        colors.successSoft,
        AppStrings.expenseParking,
      ),
      ExpenseCategory.others => (
        IconPath.moreSquare,
        colors.indigo,
        colors.indigoSoft,
        AppStrings.expenseOthers,
      ),
    };

    final paymentLabel = switch (expense.paymentMethod) {
      PaymentMethod.bank => AppStrings.paymentBank,
      PaymentMethod.nagad => AppStrings.paymentNagad,
      PaymentMethod.bkash => AppStrings.paymentBkash,
      PaymentMethod.cash => AppStrings.paymentCash,
    };

    return Row(
      children: [
        HomeIconBadge(
          icon: icon,
          iconSize: AppDimensions.icon16,
          color: color,
          softColor: softColor,
        ),
        SizedBox(width: getWidth(AppDimensions.space8)),

        // Category, vehicle and time
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(text: title.tr, style: textTheme.labelMedium),
              SizedBox(height: getHeight(AppDimensions.space3)),
              Row(
                children: [
                  Flexible(
                    child: CustomText(
                      text: expense.vehicleName,
                      style: textTheme.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: getWidth(AppDimensions.space2),
                    ),
                    child: Container(
                      width: getRadius(AppDimensions.metaDotSize),
                      height: getRadius(AppDimensions.metaDotSize),
                      decoration: BoxDecoration(
                        color: colors.border,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  CustomText(
                    text: AppFormatters.time(expense.date),
                    style: textTheme.bodySmall,
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(width: getWidth(AppDimensions.space8)),

        // Amount and payment method
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            CustomText(
              text: AppFormatters.money(expense.amount),
              style: textTheme.labelMedium,
            ),
            CustomText(text: paymentLabel.tr, style: textTheme.bodySmall),
          ],
        ),
      ],
    );
  }
}
