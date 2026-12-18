import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

enum AppThemeStyle {
  daylight, // Default Light Mode (F7 Developer Standard)
  sunset,   // Warm Cozy Amber Light Mode
  night,    // Night Shift Dark Mode
}

class TidyPalette {
  final Color scaffoldBg;
  final Color cardBg;
  final Color cardBorder;
  final Color textPrimary;
  final Color textSecondary;
  final Color navBarTop;
  final Color navBarBottom;
  final Color navActiveTab;
  final Color roomBackdrop;
  final Color overlayTint;
  final Brightness brightness;

  const TidyPalette({
    required this.scaffoldBg,
    required this.cardBg,
    required this.cardBorder,
    required this.textPrimary,
    required this.textSecondary,
    required this.navBarTop,
    required this.navBarBottom,
    required this.navActiveTab,
    required this.roomBackdrop,
    required this.overlayTint,
    required this.brightness,
  });

  // Shared Tidy Room signature glossy brand accents
  static const Color royalBlueLight = Color(0xFF3DA6FF);
  static const Color royalBlue = Color(0xFF1F7CE8);
  static const Color royalBlueDark = Color(0xFF1252B0);
  static const Color inkOutline = Color(0xFF4B3022);
  static const Color trayCream = Color(0xFFFFF8EB);
  static const Color traySlotBeige = Color(0xFFE7D8C3);
  static const Color emeraldLight = Color(0xFF48DC6E);
  static const Color emerald = Color(0xFF23B84B);
  static const Color emeraldDark = Color(0xFF138130);
  static const Color amberLight = Color(0xFFFFD54F);
  static const Color amber = Color(0xFFFFA800);
  static const Color amberDark = Color(0xFFCC7100);
  static const Color coralRed = Color(0xFFE94B43);
  static const Color coralDark = Color(0xFFB52B24);
  static const Color cyanGlow = Color(0xFF69F0FF);
  static const Color f7SplashBg = Color(0xFF07060C);

  static const TidyPalette daylight = TidyPalette(
    scaffoldBg: Color(0xFFFFF6EA),
    cardBg: Color(0xFFFFFFFF),
    cardBorder: Color(0xFFE3D3BF),
    textPrimary: Color(0xFF2C2330),
    textSecondary: Color(0xFF6B5D54),
    navBarTop: Color(0xFF2B88F0),
    navBarBottom: Color(0xFF175FC4),
    navActiveTab: Color(0xFF4DA6FF),
    roomBackdrop: Color(0xFFFFF5E5),
    overlayTint: Color(0x00000000),
    brightness: Brightness.light,
  );

  static const TidyPalette sunset = TidyPalette(
    scaffoldBg: Color(0xFFFFEFE0),
    cardBg: Color(0xFFFFFAF4),
    cardBorder: Color(0xFFE8C5A5),
    textPrimary: Color(0xFF3B241A),
    textSecondary: Color(0xFF7D5540),
    navBarTop: Color(0xFF2F84DE),
    navBarBottom: Color(0xFF1C58A8),
    navActiveTab: Color(0xFF53A3F5),
    roomBackdrop: Color(0xFFFFEBD6),
    overlayTint: Color(0x16FF8A3D),
    brightness: Brightness.light,
  );

  static const TidyPalette night = TidyPalette(
    scaffoldBg: Color(0xFF181D2B),
    cardBg: Color(0xFF232A3D),
    cardBorder: Color(0xFF394461),
    textPrimary: Color(0xFFF3F6FF),
    textSecondary: Color(0xFFB3BFD9),
    navBarTop: Color(0xFF1C4C91),
    navBarBottom: Color(0xFF123263),
    navActiveTab: Color(0xFF2E6EC7),
    roomBackdrop: Color(0xFF1D2436),
    overlayTint: Color(0x36101B38),
    brightness: Brightness.dark,
  );

  static TidyPalette of(AppThemeStyle style) {
    switch (style) {
      case AppThemeStyle.daylight:
        return daylight;
      case AppThemeStyle.sunset:
        return sunset;
      case AppThemeStyle.night:
        return night;
    }
  }
}

class TidyTextStyles {
  /// Used only by headless screenshot tests to bind local TTF fonts without HTTP.
  static bool useTestFont = false;

  static TextStyle display(double size, {Color color = Colors.white, FontWeight weight = FontWeight.w700}) {
    if (useTestFont) {
      return TextStyle(
        fontFamily: 'Fredoka',
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: 1.12,
      );
    }
    return GoogleFonts.fredoka(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: 1.12,
    );
  }

  static TextStyle body(double size, {Color color = const Color(0xFF2C2330), FontWeight weight = FontWeight.w600}) {
    if (useTestFont) {
      return TextStyle(
        fontFamily: 'Nunito',
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: 1.38,
      );
    }
    return GoogleFonts.nunito(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: 1.38,
    );
  }
}

ThemeData buildAppTheme(AppThemeStyle style) {
  final p = TidyPalette.of(style);
  final base = p.brightness == Brightness.dark
      ? ThemeData.dark(useMaterial3: true)
      : ThemeData.light(useMaterial3: true);

  return base.copyWith(
    scaffoldBackgroundColor: p.scaffoldBg,
    colorScheme: ColorScheme.fromSeed(
      seedColor: TidyPalette.royalBlue,
      brightness: p.brightness,
      surface: p.cardBg,
    ),
    textTheme: (TidyTextStyles.useTestFont
            ? base.textTheme.apply(fontFamily: 'Nunito')
            : GoogleFonts.nunitoTextTheme(base.textTheme))
        .apply(
      bodyColor: p.textPrimary,
      displayColor: p.textPrimary,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: true,
      foregroundColor: p.textPrimary,
      titleTextStyle: TidyTextStyles.display(20, color: p.textPrimary),
    ),
  );
}
