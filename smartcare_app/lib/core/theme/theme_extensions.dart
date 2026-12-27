import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

/// Small helpers so widgets can adapt to light/dark without repeating logic.
extension AppThemeContext on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  Color get mutedText => isDark ? AppColors.darkTextMuted : AppColors.textMuted;

  Color get faintText => isDark ? AppColors.darkTextFaint : AppColors.textFaint;
}
