
import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'text_theme.dart';

abstract final class AppTheme {

  // ==========================================================
  // PUBLIC THEMES
  // ==========================================================

  static final ThemeData lightTheme = _createLightTheme();

  static final ThemeData darkTheme = _createDarkTheme();

  // ==========================================================
  // LIGHT THEME
  // ==========================================================

  static ThemeData _createLightTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      fontFamily: AppTextTheme.fontFamily,

      primaryColor: AppColors.teal,
      scaffoldBackgroundColor: AppColors.canvas,

      colorScheme: const ColorScheme.light(
        primary: AppColors.teal,
        onPrimary: Colors.white,
        primaryContainer: AppColors.mint,
        onPrimaryContainer: AppColors.tealDeep,

        secondary: AppColors.tealSoft,
        onSecondary: AppColors.tealDeep,

        secondaryContainer: AppColors.mintLight,
        onSecondaryContainer: AppColors.tealDeep,

        tertiary: AppColors.accent,
        onTertiary: Color(0xFF082F49),

        error: AppColors.error,
        onError: Colors.white,

        surface: AppColors.surface,
        onSurface: AppColors.textMain,

        outline: AppColors.outline,
        outlineVariant: AppColors.separator,
      ),

      textTheme: AppTextTheme.textTheme,

      appBarTheme: _appBarTheme(
        background: AppColors.surface,
        foreground: AppColors.textMain,
      ),

      cardTheme: _cardTheme(
        background: AppColors.surface,
        border: AppColors.outline,
      ),

      inputDecorationTheme: _inputTheme(
        fill: AppColors.inputSurface,
        border: AppColors.outline,
        focused: AppColors.teal,
        text: AppColors.textMain,
        hint: AppColors.textFaint,
        label: AppColors.textMuted,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: _filledButtonStyle(
          AppColors.primaryButton,
          AppColors.primaryButtonText,
        ),
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: _filledButtonStyle(
          AppColors.primaryButton,
          AppColors.primaryButtonText,
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: _outlinedButtonStyle(
          AppColors.teal,
          AppColors.outline,
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: _textButtonStyle(AppColors.teal),
      ),

      floatingActionButtonTheme: _fabTheme(
        background: AppColors.teal,
        foreground: Colors.white,
      ),

      navigationBarTheme: _navigationTheme(
        background: AppColors.navBackground,
        selected: AppColors.navSelected,
        unselected: AppColors.navUnselected,
        indicator: AppColors.navIndicator,
      ),

      dividerTheme: const DividerThemeData(
        color: AppColors.separator,
        thickness: 1,
        space: 1,
      ),

      dialogTheme: _dialogTheme(
        background: AppColors.surface,
        titleColor: AppColors.textMain,
        contentColor: AppColors.textMuted,
      ),

      snackBarTheme: _snackbarTheme(
        background: AppColors.notificationBackground,
      ),

      chipTheme: _chipTheme(
        background: AppColors.greyLight,
        selected: AppColors.mint,
        text: AppColors.textMain,
        disabled: AppColors.disabledButton,
      ),

      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.teal,
        linearTrackColor: AppColors.mint,
        circularTrackColor: AppColors.mint,
      ),

      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.teal;
          }
          return Colors.transparent;
        }),
        checkColor: const WidgetStatePropertyAll(Colors.white),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5),
        ),
      ),

      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? Colors.white
              : AppColors.grey;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? AppColors.teal
              : AppColors.outline;
        }),
      ),

      listTileTheme: const ListTileThemeData(
        iconColor: AppColors.textMuted,
        textColor: AppColors.textMain,
        contentPadding: EdgeInsets.symmetric(horizontal: 16),
      ),
    );
  }

  // ==========================================================
  // DARK THEME
  // ==========================================================

  static ThemeData _createDarkTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      fontFamily: AppTextTheme.fontFamily,

      primaryColor: AppColors.darkPrimary,
      scaffoldBackgroundColor: AppColors.darkCanvas,

      colorScheme: const ColorScheme.dark(
        primary: AppColors.darkPrimary,
        onPrimary: AppColors.darkCanvas,
        primaryContainer: AppColors.darkPrimaryContainer,
        onPrimaryContainer: AppColors.darkTextMain,

        secondary: AppColors.darkSecondary,
        onSecondary: AppColors.darkCanvas,

        secondaryContainer: AppColors.darkSurfaceAlt,
        onSecondaryContainer: AppColors.darkTextMain,

        tertiary: AppColors.accent,
        onTertiary: AppColors.darkCanvas,

        error: Color(0xFFF87171),
        onError: AppColors.darkCanvas,

        surface: AppColors.darkSurface,
        onSurface: AppColors.darkTextMain,

        outline: AppColors.darkOutline,
        outlineVariant: AppColors.darkSeparator,
      ),

      textTheme: AppTextTheme.darkTextTheme,

      appBarTheme: _appBarTheme(
        background: AppColors.darkCanvas,
        foreground: AppColors.darkTextMain,
      ),

      cardTheme: _cardTheme(
        background: AppColors.darkSurface,
        border: AppColors.darkOutline,
      ),

      inputDecorationTheme: _inputTheme(
        fill: AppColors.darkInput,
        border: AppColors.darkOutline,
        focused: AppColors.darkPrimary,
        text: AppColors.darkTextMain,
        hint: AppColors.darkTextFaint,
        label: AppColors.darkTextMuted,
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: _filledButtonStyle(
          AppColors.darkPrimary,
          AppColors.darkCanvas,
        ),
      ),

      filledButtonTheme: FilledButtonThemeData(
        style: _filledButtonStyle(
          AppColors.darkPrimary,
          AppColors.darkCanvas,
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: _outlinedButtonStyle(
          AppColors.darkPrimary,
          AppColors.darkOutline,
        ),
      ),

      textButtonTheme: TextButtonThemeData(
        style: _textButtonStyle(AppColors.darkPrimary),
      ),

      floatingActionButtonTheme: _fabTheme(
        background: AppColors.darkPrimary,
        foreground: AppColors.darkCanvas,
      ),

      navigationBarTheme: _navigationTheme(
        background: AppColors.navBackgroundDark,
        selected: AppColors.navSelectedDark,
        unselected: AppColors.navUnselectedDark,
        indicator: AppColors.navIndicatorDark,
      ),

      dividerTheme: const DividerThemeData(
        color: AppColors.darkSeparator,
        thickness: 1,
        space: 1,
      ),

      dialogTheme: _dialogTheme(
        background: AppColors.darkSurface,
        titleColor: AppColors.darkTextMain,
        contentColor: AppColors.darkTextMuted,
      ),

      snackBarTheme: _snackbarTheme(
        background: const Color(0xFF30443F),
      ),

      chipTheme: _chipTheme(
        background: AppColors.darkSurfaceAlt,
        selected: AppColors.darkPrimaryContainer,
        text: AppColors.darkTextMain,
        disabled: AppColors.darkOutline,
      ),

      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.darkPrimary,
        linearTrackColor: AppColors.darkPrimaryContainer,
        circularTrackColor: AppColors.darkPrimaryContainer,
      ),

      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? AppColors.darkPrimary
              : Colors.transparent;
        }),
        checkColor: const WidgetStatePropertyAll(
          AppColors.darkCanvas,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5),
        ),
      ),

      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? AppColors.darkCanvas
              : AppColors.darkTextMuted;
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          return states.contains(WidgetState.selected)
              ? AppColors.darkPrimary
              : AppColors.darkOutline;
        }),
      ),

      listTileTheme: const ListTileThemeData(
        iconColor: AppColors.darkTextMuted,
        textColor: AppColors.darkTextMain,
        contentPadding: EdgeInsets.symmetric(horizontal: 16),
      ),
    );
  }

  // ==========================================================
  // COMPONENT BUILDERS
  // ==========================================================

  static AppBarTheme _appBarTheme({
    required Color background,
    required Color foreground,
  }) {
    return AppBarTheme(
      backgroundColor: background,
      foregroundColor: foreground,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      iconTheme: IconThemeData(
        color: foreground,
        size: 22,
      ),
      titleTextStyle: TextStyle(
        fontFamily: AppTextTheme.fontFamily,
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: foreground,
      ),
    );
  }

  static CardThemeData _cardTheme({
    required Color background,
    required Color border,
  }) {
    return CardThemeData(
      color: background,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: border),
      ),
    );
  }

  static InputDecorationTheme _inputTheme({
    required Color fill,
    required Color border,
    required Color focused,
    required Color text,
    required Color hint,
    required Color label,
  }) {
    OutlineInputBorder outline(Color color, [double width = 1]) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: color,
          width: width,
        ),
      );
    }

    return InputDecorationTheme(
      filled: true,
      fillColor: fill,

      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),

      hintStyle: TextStyle(
        fontFamily: AppTextTheme.fontFamily,
        fontSize: 13,
        color: hint,
      ),

      labelStyle: TextStyle(
        fontFamily: AppTextTheme.fontFamily,
        fontSize: 13,
        color: label,
      ),

      floatingLabelStyle: TextStyle(
        fontFamily: AppTextTheme.fontFamily,
        fontSize: 13,
        color: focused,
        fontWeight: FontWeight.w500,
      ),

      prefixIconColor: label,
      suffixIconColor: label,

      border: outline(border),
      enabledBorder: outline(border),
      focusedBorder: outline(focused, 1.5),

      errorBorder: outline(AppColors.error),
      focusedErrorBorder: outline(AppColors.error, 1.5),
    );
  }

  static ButtonStyle _filledButtonStyle(
    Color background,
    Color foreground,
  ) {
    return FilledButton.styleFrom(
      backgroundColor: background,
      foregroundColor: foreground,
      disabledBackgroundColor: AppColors.disabledButton,
      disabledForegroundColor: AppColors.disabledButtonText,
      elevation: 0,
      minimumSize: const Size(0, 50),
      padding: const EdgeInsets.symmetric(
        horizontal: 22,
        vertical: 14,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      textStyle: AppTextTheme.button,
    );
  }

  static ButtonStyle _outlinedButtonStyle(
    Color foreground,
    Color border,
  ) {
    return OutlinedButton.styleFrom(
      foregroundColor: foreground,
      backgroundColor: Colors.transparent,
      side: BorderSide(color: border),
      minimumSize: const Size(0, 48),
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 14,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      textStyle: AppTextTheme.button,
    );
  }

  static ButtonStyle _textButtonStyle(Color foreground) {
    return TextButton.styleFrom(
      foregroundColor: foreground,
      textStyle: AppTextTheme.button,
    );
  }

  static FloatingActionButtonThemeData _fabTheme({
    required Color background,
    required Color foreground,
  }) {
    return FloatingActionButtonThemeData(
      backgroundColor: background,
      foregroundColor: foreground,
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    );
  }

  static NavigationBarThemeData _navigationTheme({
    required Color background,
    required Color selected,
    required Color unselected,
    required Color indicator,
  }) {
    return NavigationBarThemeData(
      backgroundColor: background,
      elevation: 0,
      height: 68,
      indicatorColor: indicator,

      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,

      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        final active = states.contains(WidgetState.selected);

        return TextStyle(
          fontFamily: AppTextTheme.fontFamily,
          fontSize: 11,
          fontWeight: active
              ? FontWeight.w600
              : FontWeight.w500,
          color: active ? selected : unselected,
        );
      }),

      iconTheme: WidgetStateProperty.resolveWith((states) {
        final active = states.contains(WidgetState.selected);

        return IconThemeData(
          color: active ? selected : unselected,
          size: 23,
        );
      }),
    );
  }

  static DialogThemeData _dialogTheme({
    required Color background,
    required Color titleColor,
    required Color contentColor,
  }) {
    return DialogThemeData(
      backgroundColor: background,
      surfaceTintColor: Colors.transparent,
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      titleTextStyle: TextStyle(
        fontFamily: AppTextTheme.fontFamily,
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: titleColor,
      ),
      contentTextStyle: TextStyle(
        fontFamily: AppTextTheme.fontFamily,
        fontSize: 14,
        height: 1.5,
        color: contentColor,
      ),
    );
  }

  static SnackBarThemeData _snackbarTheme({
    required Color background,
  }) {
    return SnackBarThemeData(
      backgroundColor: background,
      behavior: SnackBarBehavior.floating,
      elevation: 2,
      insetPadding: const EdgeInsets.all(16),
      contentTextStyle: const TextStyle(
        fontFamily: AppTextTheme.fontFamily,
        fontSize: 13,
        color: Colors.white,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  static ChipThemeData _chipTheme({
    required Color background,
    required Color selected,
    required Color text,
    required Color disabled,
  }) {
    return ChipThemeData(
      backgroundColor: background,
      selectedColor: selected,
      disabledColor: disabled,
      labelStyle: TextStyle(
        fontFamily: AppTextTheme.fontFamily,
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: text,
      ),
      side: BorderSide.none,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
    );
  }
}
