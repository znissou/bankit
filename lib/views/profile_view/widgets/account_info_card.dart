import 'package:flutter/material.dart';
import 'package:bankit/extensions.dart';
import 'package:bankit/colors.dart';
import 'info_row.dart';

class AccountInfoCard extends StatelessWidget {
  const AccountInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: context.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.borderDark : AppColors.borderLight,
        ),
        boxShadow: isDark
            ? []
            : [
                BoxShadow(
                  color: AppColors.shadowLight,
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
      ),
      child: Column(
        children: [
          InfoRow(
            icon: Icons.email_outlined,
            text: "john.doe@example.com",
            isDark: isDark,
          ),
          const Divider(height: 24),
          InfoRow(
            icon: Icons.phone_outlined,
            text: "+213 555 123 456",
            isDark: isDark,
          ),
          const Divider(height: 24),
          Row(
            children: [
              Icon(
                Icons.account_balance_wallet_outlined,
                size: 20,
                color: context.textStyles.bodyMedium?.color,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "IBAN",
                      style: context.textStyles.bodySmall,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "DZ00 1234 5678 9012 3456",
                      style: context.textStyles.bodyLarge?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.copy, size: 18),
                onPressed: () {},
                color: AppColors.primary,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
