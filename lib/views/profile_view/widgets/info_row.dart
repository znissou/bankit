import 'package:flutter/material.dart';
import 'package:bankit/extensions.dart';

class InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  final bool isDark;

  const InfoRow({
    super.key,
    required this.icon,
    required this.text,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: 20,
          color: context.textStyles.bodyMedium?.color,
        ),
        const SizedBox(width: 12),
        Text(
          text,
          style: context.textStyles.bodyLarge?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
