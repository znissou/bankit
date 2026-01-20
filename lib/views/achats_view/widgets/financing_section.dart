import 'package:flutter/material.dart';
import 'package:bankit/extensions.dart';
import 'package:bankit/colors.dart';

class FinancingSection extends StatelessWidget {
  const FinancingSection({super.key});

  @override
  Widget build(BuildContext context) {
    final products = [
      {
        'title': 'Personal Loan',
        'desc':
            'Instant approval for up to \$50,000 based on your credit score.',
        'eligibility': 'Min. Salary \$2000',
        'icon': Icons.monetization_on_outlined,
        'color': AppColors.success,
      },
      {
        'title': 'Car Finance',
        'desc':
            'Drive your dream car with low interest rates starting at 2.99%.',
        'eligibility': 'Down payment 10%',
        'icon': Icons.directions_car_outlined,
        'color': AppColors.warning,
      },
      {
        'title': 'Home Mortgage',
        'desc': 'Own your home with flexible repayment plans up to 25 years.',
        'eligibility': 'Salary Transfer',
        'icon': Icons.home_work_outlined,
        'color': AppColors.info,
      },
    ];

    return Column(
      children: products.map((item) {
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: context.cardColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: context.isDark
                  ? AppColors.borderDark
                  : AppColors.borderLight,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: (item['color'] as Color).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      item['icon'] as IconData,
                      color: item['color'] as Color,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['title'] as String,
                          style: context.textStyles.bodyLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item['desc'] as String,
                          style: context.textStyles.bodyMedium?.copyWith(
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: context.isDark
                          ? AppColors.darkElevated
                          : AppColors.lightElevated,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      item['eligibility'] as String,
                      style: context.textStyles.bodySmall?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {},
                    child: Text(
                      "Apply Now",
                      style: TextStyle(
                        color: context.primaryColor,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
