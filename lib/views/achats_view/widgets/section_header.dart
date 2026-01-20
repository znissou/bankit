import 'package:flutter/material.dart';
import 'package:bankit/extensions.dart';

class SectionHeader extends StatelessWidget {
  final String title;

  const SectionHeader({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: context.textStyles.headlineSmall?.copyWith(
        fontWeight: FontWeight.bold,
        fontSize: 18,
      ),
    );
  }
}
