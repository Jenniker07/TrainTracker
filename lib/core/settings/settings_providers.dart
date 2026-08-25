import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../transfer_speed.dart';
import 'settings_repository.dart';

/// Overridden in `main()` with the [SharedPreferences] instance obtained
/// before `runApp`, so settings are available synchronously everywhere else.
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError(
    'sharedPreferencesProvider must be overridden in main() with a resolved SharedPreferences instance.',
  );
});

final settingsRepositoryProvider = Provider<SettingsRepository>((ref) {
  return SettingsRepository(ref.watch(sharedPreferencesProvider));
});

class DefaultTransferSpeedController extends Notifier<TransferSpeed> {
  @override
  TransferSpeed build() =>
      ref.watch(settingsRepositoryProvider).defaultTransferSpeed;

  void set(TransferSpeed speed) {
    ref.read(settingsRepositoryProvider).setDefaultTransferSpeed(speed);
    state = speed;
  }
}

/// The default transfer-speed stage (spec 4.8), used to seed new searches
/// and to evaluate the connection-quality indicator during an active
/// journey, where there is no per-search override in scope.
final defaultTransferSpeedProvider =
    NotifierProvider<DefaultTransferSpeedController, TransferSpeed>(
  DefaultTransferSpeedController.new,
);

class LocaleOverrideController extends Notifier<Locale?> {
  @override
  Locale? build() {
    final code = ref.watch(settingsRepositoryProvider).languageOverride;
    return code == null ? null : Locale(code);
  }

  void set(Locale? locale) {
    ref
        .read(settingsRepositoryProvider)
        .setLanguageOverride(locale?.languageCode);
    state = locale;
  }
}

/// null means "follow system locale".
final localeOverrideProvider =
    NotifierProvider<LocaleOverrideController, Locale?>(
  LocaleOverrideController.new,
);
