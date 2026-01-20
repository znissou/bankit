import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:flutter/material.dart';

enum ThemeStatus { init, loading, success, error }

class ThemeCubitState {
  final ThemeStatus status;
  final ThemeMode themeMode;
  final dynamic error;

  const ThemeCubitState({
    this.status = ThemeStatus.init,
    this.themeMode = ThemeMode.system,
    this.error,
  });

  ThemeCubitState copyWith({
    ThemeStatus? status,
    ThemeMode? themeMode,
    dynamic error,
  }) {
    return ThemeCubitState(
      status: status ?? this.status,
      themeMode: themeMode ?? this.themeMode,
      error: error ?? this.error,
    );
  }
}

class ThemeCubit extends HydratedCubit<ThemeCubitState> {
  ThemeCubit() : super(const ThemeCubitState());

  void toggleTheme() {
    final newThemeMode = state.themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;

    emit(
      state.copyWith(
        themeMode: newThemeMode,
        status: ThemeStatus.success,
      ),
    );
  }

  @override
  ThemeCubitState? fromJson(Map<String, dynamic> json) {
    try {
      final themeModeString = json['themeMode'] as String?;
      ThemeMode themeMode;

      switch (themeModeString) {
        case 'light':
          themeMode = ThemeMode.light;
          break;
        case 'dark':
          themeMode = ThemeMode.dark;
          break;
        default:
          themeMode = ThemeMode.system;
      }

      return ThemeCubitState(
        status: ThemeStatus.success,
        themeMode: themeMode,
      );
    } catch (_) {
      return const ThemeCubitState();
    }
  }

  @override
  Map<String, dynamic>? toJson(ThemeCubitState state) {
    String themeModeString;

    switch (state.themeMode) {
      case ThemeMode.light:
        themeModeString = 'light';
        break;
      case ThemeMode.dark:
        themeModeString = 'dark';
        break;
      default:
        themeModeString = 'system';
    }

    return {'themeMode': themeModeString};
  }
}
