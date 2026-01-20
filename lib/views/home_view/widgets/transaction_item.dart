import 'package:flutter/material.dart';
import 'package:bankit/extensions.dart';
import 'package:bankit/colors.dart';
import 'package:bankit/models/transaction_model.dart';

class TransactionItem extends StatelessWidget {
  final TransactionModel transaction;
  final bool isCompact;

  const TransactionItem({
    super.key,
    required this.transaction,
    required this.isCompact,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    final isDeposit = transaction.type == TransactionType.deposit;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.borderDark : AppColors.borderLight,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isDeposit
                  ? (isDark
                        ? AppColors.successDarkModeLight
                        : AppColors.successLight)
                  : (isDark ? AppColors.darkElevated : AppColors.lightElevated),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              transaction.icon,
              color: isDeposit
                  ? (isDark ? AppColors.successDarkMode : AppColors.success)
                  : context.textStyles.bodyLarge?.color,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.description,
                  style: context.textStyles.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      transaction.category,
                      style: context.textStyles.bodySmall,
                    ),
                    if (!isCompact) ...[
                      Text(
                        " • ",
                        style: context.textStyles.bodySmall,
                      ),
                      Text(
                        transaction.dateTime,
                        style: context.textStyles.bodySmall,
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                "${isDeposit ? '+' : '-'}\$${transaction.amount.toStringAsFixed(2)}",
                style: context.textStyles.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: isDeposit
                      ? (isDark ? AppColors.successDarkMode : AppColors.success)
                      : (isDark ? AppColors.errorDarkMode : AppColors.error),
                ),
              ),
              if (isCompact) ...[
                const SizedBox(height: 4),
                Text(
                  transaction.dateTime,
                  style: context.textStyles.bodySmall?.copyWith(fontSize: 11),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
