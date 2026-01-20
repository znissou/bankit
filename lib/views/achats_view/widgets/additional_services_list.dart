import 'package:flutter/material.dart';
import 'package:bankit/extensions.dart';
import 'package:bankit/colors.dart';

class AdditionalServicesList extends StatelessWidget {
  const AdditionalServicesList({super.key});

  @override
  Widget build(BuildContext context) {
    final services = [
      {'title': 'Request Checkbook', 'icon': Icons.book_outlined},
      {'title': 'Replace Card', 'icon': Icons.credit_card_off_outlined},
      {'title': 'Account Certificates', 'icon': Icons.assignment_outlined},
      {'title': 'Standing Orders', 'icon': Icons.update},
    ];

    return Column(
      children: services.map((service) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: ListTile(
            tileColor: context.cardColor,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(
                color: context.isDark
                    ? AppColors.borderDark
                    : AppColors.borderLight,
              ),
            ),
            leading: Icon(
              service['icon'] as IconData,
              color: context.textStyles.bodyMedium?.color,
            ),
            title: Text(
              service['title'] as String,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
            trailing: Icon(
              Icons.chevron_right,
              size: 20,
              color: context.textStyles.bodyMedium?.color,
            ),
            onTap: () {},
          ),
        );
      }).toList(),
    );
  }
}
