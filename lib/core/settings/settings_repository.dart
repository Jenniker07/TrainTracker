import 'package:shared_preferences/shared_preferences.dart';

import '../transfer_speed.dart';

/// Persists user settings (spec section 4.8) via [SharedPreferences].
class SettingsRepository {
  SettingsRepository(this._prefs);

  final SharedPreferences _prefs;

  static const _defaultTransferSpeedKey = 'default_transfer_speed';
  static const _languageOverrideKey = 'language_override';

  TransferSpeed get defaultTransferSpeed {
    final stored = _prefs.getString(_defaultTransferSpeedKey);
    return TransferSpeed.values.firstWhere(
      (speed) => speed.name == stored,
      orElse: () => TransferSpeed.normal,
    );
  }

  Future<void> setDefaultTransferSpeed(TransferSpeed speed) =>
      _prefs.setString(_defaultTransferSpeedKey, speed.name);

  /// The user's language override (`'de'`/`'en'`), or null to follow the
  /// system locale.
  String? get languageOverride => _prefs.getString(_languageOverrideKey);

  Future<void> setLanguageOverride(String? languageCode) {
    if (languageCode == null) return _prefs.remove(_languageOverrideKey);
    return _prefs.setString(_languageOverrideKey, languageCode);
  }
}
