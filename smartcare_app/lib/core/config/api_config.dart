import 'package:flutter/foundation.dart';

/// Where the SmartCare API lives.
///
/// Override it when needed, for example on a real phone:
/// `flutter run --dart-define=API_BASE_URL=http://192.168.1.5:8000/api/v1`
abstract final class ApiConfig {
  static const String _override = String.fromEnvironment('API_BASE_URL');

  /// The base URL of version 1 of the API.
  ///
  /// The Android emulator reaches your computer through `10.0.2.2`; the iOS
  /// simulator and web use `127.0.0.1`.
  static String get baseUrl {
    if (_override.isNotEmpty) return _override;
    final isAndroid =
        !kIsWeb && defaultTargetPlatform == TargetPlatform.android;
    final host = isAndroid ? '10.0.2.2' : '127.0.0.1';
    return 'http://$host:8000/api/v1';
  }
}
