import 'package:flutter/material.dart';
import 'package:bankit/extensions.dart';
import 'package:bankit/colors.dart';

class BillPaymentsGrid extends StatelessWidget {
  const BillPaymentsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final bills = [
      {
        'icon': Icons.bolt_rounded,
        'label': 'Electricity',
        'color': AppColors.electricity,
      },
      {
        'icon': Icons.water_drop_rounded,
        'label': 'Water',
        'color': AppColors.water,
      },
      {
        'icon': Icons.local_fire_department_rounded,
        'label': 'Gas',
        'color': AppColors.gas,
      },
      {
        'icon': Icons.wifi_rounded,
        'label': 'Internet',
        'color': AppColors.internet,
      },
      {
        'icon': Icons.account_balance_rounded,
        'label': 'Govt',
        'color': AppColors.government,
      },
      {
        'icon': Icons.more_horiz_rounded,
        'label': 'More',
        'color':
            context.textStyles.bodyMedium?.color ??
            AppColors.lightTextSecondary,
      },
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        return Wrap(
          spacing: 20,
          runSpacing: 24,
          alignment: WrapAlignment.start,
          children: bills.map((bill) {
            return SizedBox(
              width: (constraints.maxWidth - 60) / 4,
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: (bill['color'] as Color).withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      bill['icon'] as IconData,
                      color: bill['color'] as Color,
                      size: 26,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    bill['label'] as String,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            );
          }).toList(),
        );
      },
    );
  }
}
