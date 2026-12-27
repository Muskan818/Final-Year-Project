import 'dart:math' as math;

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/routes.dart';

/// Common page layout for all authentication screens.
///
/// Provides a safe area, scrolling (so the keyboard never hides fields),
/// consistent 20 px padding, a centered max width on tablets, and an optional
/// back button.
class AuthPageScaffold extends StatelessWidget {
  /// Creates the layout around [child].
  const AuthPageScaffold({
    super.key,
    required this.child,
    this.showBack = false,
    this.onBack,
  });

  /// The screen content.
  final Widget child;

  /// Shows a back arrow above the content.
  final bool showBack;

  /// Custom back action. By default pops the route, or goes to the login
  /// screen when there is nothing to pop.
  final VoidCallback? onBack;

  /// Default back behaviour: pop if possible, otherwise open login.
  void _defaultBack(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(Routes.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              child: Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: 480,
                    minHeight: math.max(0, constraints.maxHeight - 36),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (showBack)
                        Align(
                          alignment: Alignment.centerLeft,
                          child: IconButton(
                            tooltip: 'Back',
                            icon: const Icon(Icons.arrow_back_rounded),
                            onPressed: onBack ?? () => _defaultBack(context),
                          ),
                        ),
                      child,
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
