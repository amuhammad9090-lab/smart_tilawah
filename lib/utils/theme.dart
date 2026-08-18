import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // ---------------------------------------------------------------------
  // Colors - "Referensi UI Smart Tilawah" design system (Navy & Gold)
  //
  // Light mode: deep navy + gold accent on white/gray. Dark mode: near-black
  // navy, same accent family so the brand reads consistently in both modes.
  // Names kept as `primaryNavy`/`accentOrange`/etc. (used as literal `const`
  // values in hundreds of places across the app) — only the hex values
  // changed, so this is a non-breaking reskin. New tokens (gold/cream/
  // mint/lavender/status colors) were added alongside for the new
  // component set (chips, badges, state banners).
  // ---------------------------------------------------------------------
  static const Color primaryNavy = Color(0xFF132B4A);      // Deep Blue — core brand color
  static const Color darkNavy = Color(0xFF0D1B2A);         // Navy — deepest shade (headers, pressed, splash)
  static const Color lightAccent = Color(0xFFF1EDFF);      // Lavender — chip/highlight bg
  static const Color accentOrange = Color(0xFFF59E0B);     // Gold — bright accent (buttons, active icons)
  static const Color secondaryOrange = Color(0xFFFCD34D);  // Soft gold — secondary highlights/gradients

  // Extra design-system tokens straight from the "Palet Warna" reference —
  // used for chip/badge/card-highlight backgrounds and status banners.
  static const Color gold = accentOrange;
  static const Color cream = Color(0xFFFFF6E5);
  static const Color mint = Color(0xFFE8F7EF);
  static const Color lavender = Color(0xFFF1EDFF);
  static const Color grayBg = Color(0xFFF3F4F6);

  // Status colors (State banners: berhasil/gagal/info/peringatan).
  static const Color statusSuccess = Color(0xFF1F9254);
  static const Color statusSuccessBg = Color(0xFFE6F6EC);
  static const Color statusError = Color(0xFFD64545);
  static const Color statusErrorBg = Color(0xFFFBEAEA);
  static const Color statusInfo = Color(0xFF2F6FED);
  static const Color statusInfoBg = Color(0xFFE9F1FE);
  static const Color statusWarning = Color(0xFFE08A2C);
  static const Color statusWarningBg = Color(0xFFFCF1DF);

  // Light-mode surfaces & text
  static const Color backgroundColor = Color(0xFFF3F4F6); // Gray — near-white, neutral
  static const Color cardColor = Colors.white;
  static const Color textPrimary = Color(0xFF10181F);     // Near-black, navy-tinted
  static const Color textSecondary = Color(0xFF5C6B78);   // Muted navy-gray
  static const Color dividerColor = Color(0xFFDEE4EA);    // Light navy-gray

  // Dark-mode surfaces & text — deep navy-black, not plain gray/black,
  // so the brand color still reads through in dark mode.
  static const Color darkBackground = Color(0xFF0A1420);  // Near-black w/ navy undertone
  static const Color darkSurface = Color(0xFF122132);     // Card / app bar surface
  static const Color darkSurfaceAlt = Color(0xFF17293D);  // Slightly raised surface (chips, inputs)
  static const Color darkTextPrimary = Color(0xFFEAF0F5); // Near-white, navy-tinted
  static const Color darkTextSecondary = Color(0xFF9BADBE); // Muted light navy-gray
  static const Color darkDivider = Color(0xFF203348);

  // ---------------------------------------------------------------------
  // Accessor dinamis buat teks/permukaan yang HARUS ikut gonta-ganti pas
  // mode gelap aktif — dipakai gantiin AppTheme.textPrimary dkk di
  // screen-screen yang udah dikonversi (lihat catatan di bawah).
  //
  // Kenapa gak ganti AppTheme.textPrimary dkk langsung jadi getter kayak
  // gini juga? Karena field itu dipakai literal di RATUSAN tempat lewat
  // `const Text(style: TextStyle(color: AppTheme.textPrimary))` — const
  // WAJIB nilai compile-time, getter non-const bakal bikin semua itu gagal
  // compile sekaligus. Makanya method BARU ini ditambahin di samping
  // (non-breaking), dipakai bertahap per file yang udah dikonversi ke
  // dark-mode-aware (buang `const` di widget yang makai).
  static Color text(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? darkTextPrimary : textPrimary;
  static Color textMuted(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? darkTextSecondary : textSecondary;
  static Color card(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? darkSurface : cardColor;
  static Color bg(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? darkBackground : backgroundColor;
  static Color divider(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? darkDivider : dividerColor;

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: primaryNavy,
    scaffoldBackgroundColor: backgroundColor,
    colorScheme: const ColorScheme.light(
      primary: primaryNavy,
      secondary: accentOrange,
      surface: cardColor,
      tertiary: secondaryOrange,
    ),

    textTheme: GoogleFonts.plusJakartaSansTextTheme().copyWith(
      displayLarge: GoogleFonts.plusJakartaSans(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: textPrimary,
      ),
      displayMedium: GoogleFonts.plusJakartaSans(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: textPrimary,
      ),
      titleLarge: GoogleFonts.plusJakartaSans(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: textPrimary,
      ),
      titleMedium: GoogleFonts.plusJakartaSans(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: textPrimary,
      ),
      bodyLarge: GoogleFonts.plusJakartaSans(
        fontSize: 16,
        color: textPrimary,
      ),
      bodyMedium: GoogleFonts.plusJakartaSans(
        fontSize: 14,
        color: textSecondary,
      ),
    ),

    cardTheme: const CardThemeData(
      elevation: 2,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      color: cardColor,
    ),

    appBarTheme: AppBarTheme(
      elevation: 0,
      backgroundColor: Colors.transparent,
      iconTheme: const IconThemeData(color: textPrimary),
      // Icon status bar (jam/baterai/wifi) jadi gelap — background app ini
      // terang, kalau dibiarin default nanti iconnya putih dan ketutup.
      systemOverlayStyle: SystemUiOverlayStyle.dark,
      titleTextStyle: GoogleFonts.plusJakartaSans(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: textPrimary,
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: accentOrange,
        foregroundColor: Colors.white,
        disabledBackgroundColor: dividerColor,
        disabledForegroundColor: textSecondary,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
        ),
        textStyle: GoogleFonts.plusJakartaSans(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: dividerColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: dividerColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: primaryNavy, width: 2),
      ),
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: cardColor,
      selectedItemColor: primaryNavy,
      unselectedItemColor: textSecondary,
      type: BottomNavigationBarType.fixed,
      elevation: 8,
    ),

    dividerTheme: const DividerThemeData(color: dividerColor, thickness: 1),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    primaryColor: accentOrange,
    scaffoldBackgroundColor: darkBackground,
    colorScheme: const ColorScheme.dark(
      primary: accentOrange,
      secondary: secondaryOrange,
      surface: darkSurface,
      tertiary: secondaryOrange,
      onSurface: darkTextPrimary,
    ),

    textTheme: GoogleFonts.plusJakartaSansTextTheme(ThemeData.dark().textTheme).copyWith(
      displayLarge: GoogleFonts.plusJakartaSans(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: darkTextPrimary,
      ),
      displayMedium: GoogleFonts.plusJakartaSans(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: darkTextPrimary,
      ),
      titleLarge: GoogleFonts.plusJakartaSans(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: darkTextPrimary,
      ),
      titleMedium: GoogleFonts.plusJakartaSans(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: darkTextPrimary,
      ),
      bodyLarge: GoogleFonts.plusJakartaSans(
        fontSize: 16,
        color: darkTextPrimary,
      ),
      bodyMedium: GoogleFonts.plusJakartaSans(
        fontSize: 14,
        color: darkTextSecondary,
      ),
    ),

    cardTheme: const CardThemeData(
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      color: darkSurface,
    ),

    appBarTheme: AppBarTheme(
      elevation: 0,
      backgroundColor: Colors.transparent,
      iconTheme: const IconThemeData(color: darkTextPrimary),
      // Dark mode: background gelap, icon status bar jadi putih/terang.
      systemOverlayStyle: SystemUiOverlayStyle.light,
      titleTextStyle: GoogleFonts.plusJakartaSans(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: darkTextPrimary,
      ),
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: accentOrange,
        foregroundColor: darkBackground,
        disabledBackgroundColor: darkDivider,
        disabledForegroundColor: darkTextSecondary,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
        ),
        textStyle: GoogleFonts.plusJakartaSans(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: darkSurfaceAlt,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: darkDivider),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: darkDivider),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: accentOrange, width: 2),
      ),
      hintStyle: GoogleFonts.plusJakartaSans(color: darkTextSecondary),
    ),

    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: darkSurface,
      selectedItemColor: accentOrange,
      unselectedItemColor: darkTextSecondary,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
    ),

    dividerTheme: const DividerThemeData(color: darkDivider, thickness: 1),
  );
}
