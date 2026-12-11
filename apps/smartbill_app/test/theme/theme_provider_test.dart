import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartbill_app/core/database/app_database.dart';
import 'package:smartbill_app/core/theme/theme_provider.dart';

void main() {
  test('theme switching persists across notifier instances', () async {
    final db = AppDatabase.inMemory();
    addTearDown(db.close);

    final notifier1 = ThemeModeNotifier(db);
    expect(notifier1.state, ThemeMode.system);

    await notifier1.setThemeMode(ThemeMode.dark);
    expect(notifier1.state, ThemeMode.dark);

    final notifier2 = ThemeModeNotifier(db);
    await notifier2.loadSavedThemeMode();
    expect(notifier2.state, ThemeMode.dark);

    await notifier2.setThemeMode(ThemeMode.light);
    final notifier3 = ThemeModeNotifier(db);
    await notifier3.loadSavedThemeMode();
    expect(notifier3.state, ThemeMode.light);
  });
}
