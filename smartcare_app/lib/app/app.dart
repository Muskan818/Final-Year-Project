import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../core/routing/app_router.dart';
import '../core/theme/app_theme.dart';

/// Root widget of SmartCare.
///
/// Wires together the theme (light/dark, following the system setting) and
/// the go_router configuration.
class SmartCareApp extends ConsumerWidget {
  /// Creates the root widget.
  const SmartCareApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);

    return MaterialApp.router(
      title: 'SmartCare',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: ThemeMode.system,
      routerConfig: router,
      // Some third-party packages (including go_router internals) still import
      // package:flutter/material.dart. This bridge makes their widgets pick up
      // our theme and localizations correctly.
      builder: (context, child) {
        return MaterialUiCompatibilityBridge(
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
