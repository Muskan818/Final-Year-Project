import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/routing/routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/theme_extensions.dart';
import '../../../../shared/widgets/widgets.dart';

/// The content of a single onboarding page.
class _OnboardingPageData {
  /// Creates the data for one page.
  const _OnboardingPageData({
    required this.icon,
    required this.color,
    required this.background,
    required this.title,
    required this.description,
  });

  /// Large illustration icon.
  final IconData icon;

  /// Accent colour of the icon.
  final Color color;

  /// Light background tint of the illustration (used in light mode).
  final Color background;

  /// Page heading.
  final String title;

  /// Supporting text under the heading.
  final String description;
}

/// Introduces SmartCare's main benefits in a swipeable carousel.
///
/// Shown only to users who have never signed in or registered. It does not
/// record anything itself: the "seen" flag is set when the user successfully
/// signs in or registers, which matches the rule that these first-run screens
/// disappear forever once the user has an account.
class OnboardingScreen extends StatefulWidget {
  /// Creates the onboarding screen.
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const List<_OnboardingPageData> _pages = [
    _OnboardingPageData(
      icon: Icons.medication_rounded,
      color: AppColors.medicine,
      background: AppColors.medicineBg,
      title: 'Never miss a dose',
      description:
          'Smart reminders for every medicine, plus alerts when stock runs low or a medicine is about to expire.',
    ),
    _OnboardingPageData(
      icon: Icons.folder_special_rounded,
      color: AppColors.document,
      background: AppColors.documentBg,
      title: 'Everything in one place',
      description:
          'Keep conditions, appointments, documents and healthcare expenses organised and available offline.',
    ),
    _OnboardingPageData(
      icon: Icons.family_restroom_rounded,
      color: AppColors.family,
      background: AppColors.familyBg,
      title: 'Care together',
      description:
          'Invite family or caregivers and choose exactly what each person can see. If a dose goes unconfirmed, the right person is alerted.',
    ),
    _OnboardingPageData(
      icon: Icons.qr_code_2_rounded,
      color: AppColors.qrSharing,
      background: AppColors.qrSharingBg,
      title: 'You stay in control',
      description:
          'Share selected information with your doctor through a secure QR code that you approve and can revoke at any time.',
    ),
  ];

  final PageController _pageController = PageController();
  int _currentPage = 0;

  /// Whether the last page is showing.
  bool get _isLastPage => _currentPage == _pages.length - 1;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  /// Animates to the page at [index].
  void _goToPage(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Column(
              children: [
                // Skip button (hidden on the last page but keeps its space).
                Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 8, 12, 0),
                    child: Visibility(
                      visible: !_isLastPage,
                      maintainSize: true,
                      maintainAnimation: true,
                      maintainState: true,
                      child: TextButton(
                        onPressed: () => _goToPage(_pages.length - 1),
                        child: const Text('Skip'),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: _pages.length,
                    onPageChanged: (index) =>
                        setState(() => _currentPage = index),
                    itemBuilder: (context, index) =>
                        _OnboardingPage(data: _pages[index]),
                  ),
                ),
                _PageDots(count: _pages.length, current: _currentPage),
                const SizedBox(height: 28),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: _isLastPage
                      ? Column(
                          children: [
                            AppButton(
                              label: 'Create account',
                              onPressed: () => context.go(Routes.register),
                            ),
                            const SizedBox(height: 8),
                            AppButton(
                              label: 'I already have an account',
                              variant: AppButtonVariant.text,
                              onPressed: () => context.go(Routes.login),
                            ),
                          ],
                        )
                      : Column(
                          children: [
                            AppButton(
                              label: 'Next',
                              trailingIcon: Icons.arrow_forward_rounded,
                              onPressed: () => _goToPage(_currentPage + 1),
                            ),
                            // Keeps the layout height identical on every page.
                            const SizedBox(height: 8),
                            const SizedBox(height: 50),
                          ],
                        ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// One page of the carousel: a large illustration, heading and description.
class _OnboardingPage extends StatelessWidget {
  /// Creates a page from [data].
  const _OnboardingPage({required this.data});

  /// What this page displays.
  final _OnboardingPageData data;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = context.isDark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Illustration: soft circle with a large icon badge.
          Container(
            width: 240,
            height: 240,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isDark
                  ? data.color.withValues(alpha: 0.10)
                  : data.background.withValues(alpha: 0.55),
            ),
            alignment: Alignment.center,
            child: IconBadge(
              icon: data.icon,
              color: data.color,
              background: data.background,
              size: 140,
              iconSize: 70,
              radius: 44,
            ),
          ),
          const SizedBox(height: 40),
          Text(
            data.title,
            style: theme.textTheme.headlineMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          Text(
            data.description,
            style: theme.textTheme.bodyLarge?.copyWith(
              color: context.mutedText,
              height: 1.55,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

/// The row of dots under the carousel; the current page's dot is wider.
class _PageDots extends StatelessWidget {
  /// Creates dots for [count] pages with [current] highlighted.
  const _PageDots({required this.count, required this.current});

  /// Total number of pages.
  final int count;

  /// Index of the page currently showing.
  final int current;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (var i = 0; i < count; i++)
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            margin: const EdgeInsets.symmetric(horizontal: 4),
            width: i == current ? 26 : 8,
            height: 8,
            decoration: BoxDecoration(
              color: i == current ? scheme.primary : scheme.outline,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
      ],
    );
  }
}
