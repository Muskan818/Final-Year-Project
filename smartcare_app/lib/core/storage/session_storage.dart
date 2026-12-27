import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../../features/auth/domain/auth_session.dart';

/// Provides the app-wide [SessionStorage].
final sessionStorageProvider = Provider<SessionStorage>((ref) {
  return SessionStorage();
});

/// Saves the signed-in [AuthSession] (including tokens) in the platform's
/// secure storage (iOS Keychain / Android Keystore-backed storage).
///
/// Tokens must never be stored in `SharedPreferences` or in plain files.
class SessionStorage {
  /// Creates the storage. Pass [storage] in tests to use a fake.
  SessionStorage([FlutterSecureStorage? storage])
      : _storage = storage ?? const FlutterSecureStorage();

  final FlutterSecureStorage _storage;

  static const String _sessionKey = 'auth_session';

  /// Reads the saved session.
  ///
  /// Returns `null` if nobody is signed in, or if the stored data is
  /// unreadable (in which case it is deleted so the user can sign in again).
  Future<AuthSession?> read() async {
    try {
      final raw = await _storage.read(key: _sessionKey);
      if (raw == null) return null;
      return AuthSession.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      await clear();
      return null;
    }
  }

  /// Saves [session], replacing any previous one.
  Future<void> save(AuthSession session) {
    return _storage.write(key: _sessionKey, value: jsonEncode(session.toJson()));
  }

  /// Deletes the saved session (used on sign-out).
  Future<void> clear() async {
    try {
      await _storage.delete(key: _sessionKey);
    } catch (_) {
      // Nothing useful to do if deletion fails; the next read re-validates.
    }
  }
}
