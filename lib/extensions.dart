import 'package:flutter/material.dart';

extension ThemeExtension on BuildContext {
  ThemeData get theme => Theme.of(this);

  bool get isDark => theme.brightness == Brightness.dark;

  ColorScheme get colors => theme.colorScheme;

  TextTheme get textStyles => theme.textTheme;

  // Quick access to common colors
  Color get primaryColor => colors.primary;
  Color get backgroundColor => theme.scaffoldBackgroundColor;
  Color get cardColor => theme.cardTheme.color ?? Colors.white;
  Color get textColor => textStyles.bodyLarge?.color ?? Colors.black;
  Color get secondaryTextColor => textStyles.bodySmall?.color ?? Colors.grey;
}
