
import 'package:material_ui/material_ui.dart';
import 'app_colors.dart';

abstract final class AppTextTheme {

  static const String fontFamily = 'Poppins';

  // ----------------------------------------------------------
  // TYPOGRAPHY SCALE
  // ----------------------------------------------------------

  static const TextStyle display = TextStyle(
    fontFamily: fontFamily,
    fontSize: 36,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.8,
    height: 1.2,
    color: AppColors.textMain,
  );

  static const TextStyle heading = TextStyle(
    fontFamily: fontFamily,
    fontSize: 28,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.5,
    height: 1.25,
    color: AppColors.textMain,
  );

  static const TextStyle pageTitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 24,
    fontWeight: FontWeight.w600,
    height: 1.3,
    color: AppColors.textMain,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 20,
    fontWeight: FontWeight.w600,
    height: 1.35,
    color: AppColors.textMain,
  );

  static const TextStyle cardTitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 1.4,
    color: AppColors.textMain,
  );

  // ----------------------------------------------------------
  // BODY CONTENT
  // ----------------------------------------------------------

  static const TextStyle body = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 1.6,
    color: AppColors.textMain,
  );

  static const TextStyle bodySecondary = TextStyle(
    fontFamily: fontFamily,
    fontSize: 13,
    fontWeight: FontWeight.w400,
    height: 1.5,
    color: AppColors.textMuted,
  );

  static const TextStyle caption = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 1.4,
    color: AppColors.textMuted,
  );

  static const TextStyle overline = TextStyle(
    fontFamily: fontFamily,
    fontSize: 11,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.4,
    color: AppColors.textMuted,
  );

  // ----------------------------------------------------------
  // INTERACTIVE TEXT
  // ----------------------------------------------------------

  static const TextStyle button = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.1,
  );

  static const TextStyle input = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textMain,
  );

  static const TextStyle inputHint = TextStyle(
    fontFamily: fontFamily,
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.textFaint,
  );

  static const TextStyle link = TextStyle(
    fontFamily: fontFamily,
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: AppColors.teal,
  );

  // ----------------------------------------------------------
  // STATUS TEXT
  // ----------------------------------------------------------

  static const TextStyle success = TextStyle(
    fontFamily: fontFamily,
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: AppColors.successText,
  );

  static const TextStyle warning = TextStyle(
    fontFamily: fontFamily,
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: AppColors.warningText,
  );

  static const TextStyle error = TextStyle(
    fontFamily: fontFamily,
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: AppColors.errorText,
  );

  // ----------------------------------------------------------
  // MATERIAL TEXT THEME
  // ----------------------------------------------------------

  static const TextTheme textTheme = TextTheme(
    displayLarge: display,
    displayMedium: heading,
    displaySmall: pageTitle,

    headlineLarge: heading,
    headlineMedium: pageTitle,
    headlineSmall: sectionTitle,

    titleLarge: sectionTitle,
    titleMedium: cardTitle,
    titleSmall: TextStyle(
      fontFamily: fontFamily,
      fontSize: 14,
      fontWeight: FontWeight.w600,
      color: AppColors.textMain,
    ),

    bodyLarge: TextStyle(
      fontFamily: fontFamily,
      fontSize: 16,
      height: 1.5,
      color: AppColors.textMain,
    ),
    bodyMedium: body,
    bodySmall: bodySecondary,

    labelLarge: button,
    labelMedium: TextStyle(
      fontFamily: fontFamily,
      fontSize: 12,
      fontWeight: FontWeight.w500,
      color: AppColors.textMain,
    ),
    labelSmall: overline,
  );

  // ----------------------------------------------------------
  // DARK MODE TYPOGRAPHY
  // ----------------------------------------------------------

  static final TextTheme darkTextTheme = textTheme.apply(
    bodyColor: AppColors.darkTextMain,
    displayColor: AppColors.darkTextMain,
  ).copyWith(
    bodySmall: bodySecondary.copyWith(
      color: AppColors.darkTextMuted,
    ),
    labelSmall: overline.copyWith(
      color: AppColors.darkTextMuted,
    ),
  );

  // ----------------------------------------------------------
  // HELPER STYLES
  // ----------------------------------------------------------

  static TextStyle primaryLabel({double size = 14}) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: size,
      fontWeight: FontWeight.w600,
      color: AppColors.teal,
    );
  }

  static TextStyle mutedLabel({double size = 13}) {
    return TextStyle(
      fontFamily: fontFamily,
      fontSize: size,
      fontWeight: FontWeight.w400,
      color: AppColors.textMuted,
    );
  }

  static TextStyle adaptive(
    BuildContext context, {
    double size = 14,
    FontWeight weight = FontWeight.w400,
    Color? color,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return TextStyle(
      fontFamily: fontFamily,
      fontSize: size,
      fontWeight: weight,
      color: color ??
          (isDark
              ? AppColors.darkTextMain
              : AppColors.textMain),
    );
  }
}
