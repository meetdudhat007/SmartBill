import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:smartbill_app/core/constants/app_constants.dart';
import 'package:smartbill_app/core/database/app_database.dart';
import 'package:smartbill_app/core/database/database_provider.dart';

final themeModeProvider =
    StateNotifierProvider<ThemeModeNotifier, ThemeMode>((ref) {
  final database = ref.watch(appDatabaseProvider);
  return ThemeModeNotifier(database);
});

class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  ThemeModeNotifier(this._database) : super(ThemeMode.system);

  final AppDatabase _database;

  Future<void> loadSavedThemeMode() async {
    final saved = await _database.getPreference(AppConstants.prefThemeMode);
    if (saved == null) return;
    state = _parseThemeMode(saved);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = mode;
    await _database.setPreference(AppConstants.prefThemeMode, mode.name);
  }

  static ThemeMode _parseThemeMode(String raw) {
    return switch (raw.toLowerCase()) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }
}
