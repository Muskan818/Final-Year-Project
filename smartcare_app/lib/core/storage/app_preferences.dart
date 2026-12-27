import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Provides the [SharedPreferences] instance.
///
/// It is created once in `main()` (before `runApp`) and injected with an
/// override, so the rest of the app can read preferences synchronously.
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError(
    'sharedPreferencesProvider must be overridden in main().',
  );
});

/// Provides [AppPreferences] backed by [sharedPreferencesProvider].
final appPreferencesProvider = Provider<AppPreferences>((ref) {
  return AppPreferences(ref.watch(sharedPreferencesProvider));
});

/// Non-sensitive app settings stored on the device.
///
/// Do NOT store tokens or medical data here. `SharedPreferences` is plain
/// text. Use `SessionStorage` (secure storage) for credentials.
class AppPreferences {
  /// Creates preferences backed by [_prefs].
  AppPreferences(this._prefs);

  final SharedPreferences _prefs;

  static const String _introCompletedKey = 'intro_completed';

  /// Whether the user has ever signed in or registered on this device.
  ///
  /// While this is false, the splash and onboarding screens are shown. Once
  /// true, they are never shown again, even after signing out.
  bool get hasCompletedIntro => _prefs.getBool(_introCompletedKey) ?? false;

  /// Records that the user has signed in or registered, which permanently
  /// disables the splash and onboarding screens on this device.
  Future<void> markIntroCompleted() async {
    await _prefs.setBool(_introCompletedKey, true);
  }
}
