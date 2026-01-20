import 'package:flutter/material.dart';
import 'package:bankit/colors.dart';
import 'transfer_card.dart';

class TransfersList extends StatelessWidget {
  const TransfersList({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: const TransferCard(
            title: "Internal",
            icon: Icons.sync_alt,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: const TransferCard(
            title: "Bank Transfer",
            icon: Icons.account_balance,
            color: AppColors.secondary,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: const TransferCard(
            title: "International",
            icon: Icons.public,
            color: AppColors.government,
          ),
        ),
      ],
    );
  }
}
