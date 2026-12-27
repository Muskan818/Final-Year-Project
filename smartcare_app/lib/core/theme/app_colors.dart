
import 'package:material_ui/material_ui.dart';

/// SmartCare application colour foundation.
///
/// Centralised colour tokens for consistent UI across
/// Patient, Caregiver, Healthcare and Admin modules.
abstract final class AppColors {

  // ----------------------------------------------------------
  // 01. BRAND IDENTITY
  // ----------------------------------------------------------

  static const Color teal = Color(0xFF0F766E);
  static const Color tealDeep = Color(0xFF115E59);
  static const Color tealSoft = Color(0xFF14B8A6);
  static const Color tealLight = Color(0xFF5EEAD4);
  static const Color mint = Color(0xFFE6F4F1);
  static const Color mintLight = Color(0xFFF0FDFA);

  static const Color accent = Color(0xFF38BDF8);
  static const Color accentSoft = Color(0xFFE0F2FE);

  // ----------------------------------------------------------
  // 02. LIGHT APPEARANCE
  // ----------------------------------------------------------

  static const Color canvas = Color(0xFFF7FAF9);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceAlt = Color(0xFFF0F7F5);
  static const Color inputSurface = Color(0xFFFAFCFB);

  static const Color textMain = Color(0xFF172B2A);
  static const Color textMuted = Color(0xFF647775);
  static const Color textFaint = Color(0xFF94A5A2);
  static const Color textOnBrand = Color(0xFFFFFFFF);

  static const Color outline = Color(0xFFDCE7E3);
  static const Color separator = Color(0xFFE9F0ED);

  // ----------------------------------------------------------
  // 03. DARK APPEARANCE
  // ----------------------------------------------------------

  static const Color darkCanvas = Color(0xFF101C1B);
  static const Color darkSurface = Color(0xFF192927);
  static const Color darkSurfaceAlt = Color(0xFF203532);
  static const Color darkInput = Color(0xFF1E302D);

  static const Color darkTextMain = Color(0xFFEAF5F1);
  static const Color darkTextMuted = Color(0xFFADC1BB);
  static const Color darkTextFaint = Color(0xFF829A93);

  static const Color darkOutline = Color(0xFF38504B);
  static const Color darkSeparator = Color(0xFF2A403B);

  static const Color darkPrimary = Color(0xFF5EEAD4);
  static const Color darkPrimaryContainer = Color(0xFF164E48);
  static const Color darkSecondary = Color(0xFF2DD4BF);

  // ----------------------------------------------------------
  // 04. FEEDBACK AND STATUS
  // ----------------------------------------------------------

  static const Color success = Color(0xFF16A34A);
  static const Color successBg = Color(0xFFDCFCE7);
  static const Color successText = Color(0xFF166534);

  static const Color warning = Color(0xFFD97706);
  static const Color warningBg = Color(0xFFFEF3C7);
  static const Color warningText = Color(0xFF92400E);

  static const Color error = Color(0xFFDC2626);
  static const Color errorBg = Color(0xFFFEE2E2);
  static const Color errorText = Color(0xFF991B1B);

  static const Color info = Color(0xFF2563EB);
  static const Color infoBg = Color(0xFFDBEAFE);
  static const Color infoText = Color(0xFF1E40AF);

  // ----------------------------------------------------------
  // 05. ACTION BUTTONS
  // ----------------------------------------------------------

  static const Color primaryButton = teal;
  static const Color primaryButtonText = Colors.white;

  static const Color secondaryButton = mint;
  static const Color secondaryButtonText = tealDeep;

  static const Color outlinedButton = Colors.transparent;
  static const Color outlinedButtonText = teal;

  static const Color disabledButton = Color(0xFFE2E8E5);
  static const Color disabledButtonText = Color(0xFF94A3A0);

  static const Color cancelButton = Color(0xFFF1F5F3);
  static const Color cancelButtonText = Color(0xFF475955);

  static const Color deleteButton = error;
  static const Color deleteButtonText = Colors.white;

  // ----------------------------------------------------------
  // 06. NAVIGATION
  // ----------------------------------------------------------

  static const Color navBackground = Colors.white;
  static const Color navSelected = teal;
  static const Color navIndicator = mint;
  static const Color navUnselected = Color(0xFF879792);

  static const Color navBackgroundDark = darkSurface;
  static const Color navSelectedDark = darkPrimary;
  static const Color navIndicatorDark = darkPrimaryContainer;
  static const Color navUnselectedDark = Color(0xFF9BAFA9);

  // ----------------------------------------------------------
  // 07. HEALTHCARE FEATURE COLOURS
  // ----------------------------------------------------------

  // Medication
  static const Color medicine = Color(0xFF0D9488);
  static const Color medicineBg = Color(0xFFCCFBF1);

  // Appointments
  static const Color appointment = Color(0xFF2563EB);
  static const Color appointmentBg = Color(0xFFDBEAFE);

  // Medical conditions
  static const Color condition = Color(0xFF8B5CF6);
  static const Color conditionBg = Color(0xFFEDE9FE);

  // Medical documents
  static const Color document = Color(0xFF0891B2);
  static const Color documentBg = Color(0xFFCFFAFE);

  // Healthcare expenses
  static const Color expense = Color(0xFFD97706);
  static const Color expenseBg = Color(0xFFFEF3C7);

  // Family and caregivers
  static const Color family = Color(0xFFDB2777);
  static const Color familyBg = Color(0xFFFCE7F3);

  // QR sharing and access
  static const Color qrSharing = Color(0xFF0F766E);
  static const Color qrSharingBg = Color(0xFFCCFBF1);

  // ----------------------------------------------------------
  // 08. MAPS AND LOCATION
  // ----------------------------------------------------------

  static const Color currentLocation = Color(0xFF2563EB);
  static const Color destination = teal;
  static const Color routeActive = teal;
  static const Color routeCompleted = success;
  static const Color routeUpcoming = Color(0xFF94A3B8);
  static const Color mapMarker = Color(0xFF0F766E);

  // ----------------------------------------------------------
  // 09. CONNECTIVITY
  // ----------------------------------------------------------

  static const Color online = success;
  static const Color offline = error;
  static const Color syncing = info;
  static const Color pendingSync = warning;

  // ----------------------------------------------------------
  // 10. NOTIFICATIONS
  // ----------------------------------------------------------

  static const Color notificationBackground = Color(0xFF263A37);
  static const Color notificationText = Colors.white;

  // ----------------------------------------------------------
  // 11. GENERAL UTILITIES
  // ----------------------------------------------------------

  static const Color white = Colors.white;
  static const Color black = Color(0xFF000000);
  static const Color transparent = Colors.transparent;

  static const Color grey = Color(0xFF94A3A0);
  static const Color greyDark = Color(0xFF475955);
  static const Color greyLight = Color(0xFFF1F5F3);

  // ----------------------------------------------------------
  // 12. BRAND GRADIENTS
  // ----------------------------------------------------------

  static const List<Color> brandGradient = [
    Color(0xFF0F766E),
    Color(0xFF14B8A6),
  ];

  static const List<Color> softGradient = [
    Color(0xFFF0FDFA),
    Color(0xFFE6F4F1),
  ];

  static const List<Color> healthGradient = [
    Color(0xFF115E59),
    Color(0xFF0F766E),
  ];
}
