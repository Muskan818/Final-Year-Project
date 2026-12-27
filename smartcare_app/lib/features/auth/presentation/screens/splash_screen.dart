import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/routes.dart';
import '../../../../core/storage/app_preferences.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/text_theme.dart';
import '../widgets/app_logo.dart';

/// First-run splash screen with the SmartCare branding.
///
/// Behaviour:
/// - **First launch (never signed in):** plays a short logo animation, then
///   opens the onboarding screen.
/// - **Returning users:** shows only a plain teal background while the saved
///   session is restored (normally a few milliseconds). The router then moves
///   them to the login or dashboard screen. Pair this with
///   `flutter_native_splash` using the same teal colour so there is no visible
///   flash.
class SplashScreen extends ConsumerStatefulWidget {
  /// Creates the splash screen.
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  /// Total time the branded splash stays on screen.
  static const Duration _displayDuration = Duration(milliseconds: 2600);

  late final AnimationController _controller;
  late final Animation<double> _logoFade;
  late final Animation<double> _logoScale;
  late final Animation<double> _taglineFade;
  late final bool _isFirstRun;
  Timer? _timer;

  @override
  void initState() {
    super.initState();

    _isFirstRun = !ref.read(appPreferencesProvider).hasCompletedIntro;

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    _logoFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0, 0.6, curve: Curves.easeOut),
    );
    _logoScale = Tween<double>(begin: 0.85, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0, 0.7, curve: Curves.easeOutBack),
      ),
    );
    _taglineFade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.5, 1, curve: Curves.easeIn),
    );

    if (_isFirstRun) {
      _controller.forward();
      _timer = Timer(_displayDuration, _goToOnboarding);
    }
  }

  /// Moves a first-time user on to the onboarding carousel.
  void _goToOnboarding() {
    if (mounted) context.go(Routes.onboarding);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Returning users: no branding, just the matching background colour.
    if (!_isFirstRun) {
      return const Scaffold(backgroundColor: AppColors.teal);
    }

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: AppColors.healthGradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const Spacer(flex: 3),
              FadeTransition(
                opacity: _logoFade,
                child: ScaleTransition(
                  scale: _logoScale,
                  child: Column(
                    children: [
                      const AppLogo(size: 104, onDark: true),
                      const SizedBox(height: 24),
                      Text(
                        'SmartCare',
                        style: AppTextTheme.display.copyWith(
                          color: Colors.white,
                          fontSize: 34,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
              FadeTransition(
                opacity: _taglineFade,
                child: Text(
                  'Your family’s health, together',
                  style: AppTextTheme.body.copyWith(
                    color: Colors.white.withValues(alpha: 0.85),
                  ),
                ),
              ),
              const Spacer(flex: 3),
              FadeTransition(
                opacity: _taglineFade,
                child: const Padding(
                  padding: EdgeInsets.only(bottom: 40),
                  child: SizedBox(
                    width: 22,
                    height: 22,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.2,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
