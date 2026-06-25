import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../constants/app_fonts.dart';

class AppColors {
  AppColors._();

  // ── Renttify Brand ──────────────────────────────────────────────────────────
  static const Color renttifyBlue = Color(0xFF073DA0);
  static const Color renttifyBlueDark = Color(0xFF00227B);
  static const Color renttifyBlueLight = Color(0xFF3549D0);
  static const Color renttifyScaffold = Color(0xFFFBFBFE);

  // ── Create Profile ───────────────────────────────────────────────────────────
  /// Light blue-tinted circle behind the profile avatar placeholder.
  static const Color profileImageBg = Color(0xFFE8EDFB);

  /// Secure banner gradient — matches #073DA0 → #03163A.
  static const Color secureBannerStart = Color(0xFF073DA0);
  static const Color secureBannerEnd = Color(0xFF03163A);

  // ── Primary Colors (Sleek Indigo & Violet) ──────────────────────────────────
  static const Color primary = Color(0xFF6366F1);
  static const Color primaryLight = Color(0xFF818CF8);
  static const Color primaryDark = Color(0xFF4F46E5);

  // ── Secondary Colors (Ocean Blue) ────────────────────────────────────────────
  static const Color secondary = Color(0xFF0EA5E9);
  static const Color secondaryLight = Color(0xFF38BDF8);
  static const Color secondaryDark = Color(0xFF0284C7);

  // ── Neutral Colors (Light Theme) ─────────────────────────────────────────────
  static const Color backgroundLight = Color(0xFFF8FAFC);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color textPrimaryLight = Color(0xFF0F172A);
  static const Color textSecondaryLight = Color(0xFF1E1E1E);
  static const Color textTertiaryLight = Color(0xFFAEADAD);
  static const Color textQuaternaryLight = Color(0xFF3A3A3A);
  static const Color textQuinaryLight = Color(0xFFB2AFAF);
  static const Color divider = Color(0xFFDFDFDF);
  static const Color skipColor = Color(0xFFD8D8D8);
  static const Color borderLight = Color(0xFFE9E9E9);

  // ── AppColors Common ─────────────────────────────────────────────
  static const Color ratingBg = Color(0xFFFFF4E0);
  static const Color ratingBorder = Color(0xFFE49400);
  static const Color addButton = Color(0xFFFF7A00);
  static const Color viewBgColor = Color(0xFF0098E4);
  static const Color savesChipBgColor = Color(0xFFDC2626);
  static const Color tagBg = Color(0xFFF5F5F5);
  static const Color callBg = Color(0xFFFF7900);
  static const Color assitanceBg = Color(0xFFC85E00);
  static const Color rentalBg = Color(0xFF9AC3FF);
  static const Color assistanceBg = Color(0xFFFFCA9A);
  static const Color rentalShadow = Color(0xFF132B5C);
  static const Color assistanceShadow = Color(0xFFC85E00);
  static const Color activeRentalcategory = Color(0xFF073DA0);
  static const Color activeAssistancecategory = Color(0xFFE96F01);
  static const Color inActiveCategory = Color(0xFF707070);
  static const Color viewDetailsTagBg = Color(0xFFF2F2F2);
  static const Color viewDetailsStats = Color(0xFF979797);
  static const Color aboutTitle = Color(0xFF282828);
  static const Color whatsApp = Color(0xFF008E3C);
  static const Color bgChecked = Color(0xFF067914);
  static const Color bgProfessional = Color(0xFFFEF0E7);
  static const Color reviewTextColor = Color(0xFF0F1125);
  static const Color reviewStarColor = Color(0xFFFF7F22);
  static const Color addServiceRentalBgColor = Color(0xFFFFEFE3);
  static const Color addServiceAssistanceBgColor = Color(0xFFE5EEFF);
  static const Color subtext = Color(0xFF5D5D5D);
  static const Color statusPending = Color(0xFFEF9B00);
  static const Color statusLive = Color(0xFF067914);
  static const Color performanceCardBg = Color(0xFFE45F00);
  static const Color performanceCardBg2 = Color(0xFF063692);
  static const Color performanceCardBg3 = Color(0xFFFFF7F2);
  static const Color paymentSuccessBg = Color(0xFFF2F9F5);
  static const Color successIconBgColor = Color(0xFF3EB655);
  static const Color boostBg = Color(0xFFD97600);

  // ── Neutral Colors (Dark Theme) ──────────────────────────────────────────────
  static const Color backgroundDark = Color(0xFF0F172A);
  static const Color surfaceDark = Color(0xFF1E293B);
  static const Color textPrimaryDark = Color(0xFFF8FAFC);
  static const Color textSecondaryDark = Color(0xFF94A3B8);
  static const Color borderDark = Color(0xFF334155);

  // ── Semantic Colors ───────────────────────────────────────────────────────────
  static const Color success = Color(0xFF10B981);
  static const Color error = Color(0xFFC20000);
  static const Color warning = Color(0xFFF59E0B);
  static const Color info = Color(0xFF3B82F6);
  static const Color favouriteBgGradientStart = Color(0xFFFFE4E6);
}

class AppSpacing {
  AppSpacing._();

  static const double xxs = 4.0;
  static const double xs = 8.0;
  static const double sm = 12.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
}

class AppRadius {
  AppRadius._();

  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 24.0;
  static const double round = 999.0;
}

/// Text styles using Satoshi (brand font) for headings and Google Fonts
/// for body text. Satoshi is a variable font — use [fontVariations] to
/// control weight instead of [fontWeight].
class AppTextTheme {
  AppTextTheme._();

  // ── Satoshi Headings ──────────────────────────────────────────────────────────

  static TextStyle satoshiDisplayLarge({Color? color}) => TextStyle(
        fontFamily: AppFonts.satoshi,
        fontSize: 34,
        fontVariations: const [FontVariation('wght', 700)],
        color: color,
        height: 1.2,
      );

  static TextStyle satoshiDisplayMedium({Color? color}) => TextStyle(
        fontFamily: AppFonts.satoshi,
        fontSize: 27,
        fontVariations: const [FontVariation('wght', 800)],
        color: color,
        height: 1.25,
        letterSpacing: -1,
      );

  static TextStyle satoshiTitleLarge({Color? color}) => TextStyle(
        fontFamily: AppFonts.satoshi,
        fontSize: 22,
        fontVariations: const [FontVariation('wght', 700)],
        color: color,
        height: 1.3,
      );

  static TextStyle satoshiTitleMedium({Color? color}) => TextStyle(
        fontFamily: AppFonts.satoshi,
        fontSize: 18,
        fontVariations: const [FontVariation('wght', 600)],
        color: color,
        height: 1.3,
      );

  static TextStyle satoshiBody({Color? color}) => TextStyle(
        fontFamily: AppFonts.satoshi,
        fontSize: 15,
        fontVariations: const [FontVariation('wght', 600)],
        color: color,
        height: 1.5,
        letterSpacing: -0.5,
      );

  static TextStyle satoshiBodyMedium({Color? color}) => TextStyle(
        fontFamily: AppFonts.satoshi,
        fontSize: 14,
        fontVariations: const [FontVariation('wght', 400)],
        color: color,
        height: 1.5,
      );

  static TextStyle satoshiLabel({Color? color}) => TextStyle(
        fontFamily: AppFonts.satoshi,
        fontSize: 16,
        fontVariations: const [FontVariation('wght', 600)],
        color: color,
        height: 1.4,
        letterSpacing: -0.8,
      );

  // ── Google Fonts (fallback / body) ───────────────────────────────────────────

  static TextStyle get titleLarge => GoogleFonts.outfit(
        fontSize: 22,
        fontWeight: FontWeight.bold,
      );

  static TextStyle get titleMedium => GoogleFonts.outfit(
        fontSize: 18,
        fontWeight: FontWeight.w600,
      );

  static TextStyle get bodyLarge => GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.normal,
      );

  static TextStyle get bodyMedium => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.normal,
      );

  static TextStyle get labelLarge => GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
      );

  static TextStyle satoshiHeaderGreetingHome({Color? color}) => TextStyle(
        fontFamily: AppFonts.satoshi,
        fontSize: 19,
        fontVariations: const [FontVariation('wght', 800)],
        color: color,
        letterSpacing: -1,
      );

  static TextStyle satoshiHeaderGreeting({Color? color}) => TextStyle(
        fontFamily: AppFonts.satoshi,
        fontSize: 20,
        fontVariations: const [FontVariation('wght', 800)],
        color: color,
        letterSpacing: -0.5,
      );

  static TextStyle satoshiLocation({Color? color}) => TextStyle(
        fontFamily: AppFonts.satoshi,
        fontSize: 17,
        fontVariations: const [FontVariation('wght', 600)],
        color: color,
        letterSpacing: -0.5,
      );

  static TextStyle satoshiLocationSmall({Color? color}) => TextStyle(
        fontFamily: AppFonts.satoshi,
        fontSize: 14,
        fontVariations: const [FontVariation('wght', 600)],
        color: color,
        letterSpacing: -0.3,
      );

  static TextStyle satoshiSectionTitle({Color? color}) => TextStyle(
        fontFamily: AppFonts.satoshi,
        fontSize: 17,
        fontVariations: const [FontVariation('wght', 800)],
        color: color,
        letterSpacing: -0.8,
      );

  static TextStyle satoshiSectionTitleLarge({Color? color}) => TextStyle(
        fontFamily: AppFonts.satoshi,
        fontSize: 18,
        fontVariations: const [FontVariation('wght', 800)],
        color: color,
        letterSpacing: -0.5,
      );

  static TextStyle satoshiViewAll({Color? color}) => TextStyle(
        fontFamily: AppFonts.satoshi,
        fontSize: 13,
        fontVariations: const [FontVariation('wght', 700)],
        color: color,
        letterSpacing: -0.3,
      );

  static TextStyle satoshiCategoryCardTitle({Color? color}) => TextStyle(
        fontFamily: AppFonts.satoshi,
        fontSize: 13,
        fontVariations: const [FontVariation('wght', 600)],
        color: color,
        letterSpacing: -0.5,
      );

  static TextStyle satoshiCategoryCardTitleSmall({Color? color}) => TextStyle(
        fontFamily: AppFonts.satoshi,
        fontSize: 12,
        fontVariations: const [FontVariation('wght', 700)],
        color: color,
        letterSpacing: -0.3,
      );

  static TextStyle satoshiBigTabTitle({Color? color}) => TextStyle(
        fontFamily: AppFonts.satoshi,
        fontSize: 16,
        fontVariations: const [FontVariation('wght', 800)],
        color: color,
      );

  static TextStyle satoshiBigTabSubtitle({Color? color}) => TextStyle(
        fontFamily: AppFonts.satoshi,
        fontSize: 11,
        fontVariations: const [FontVariation('wght', 500)],
        color: color,
      );

  static TextStyle satoshiCategoryPillTitle({Color? color}) => TextStyle(
        fontFamily: AppFonts.satoshi,
        fontSize: 13,
        fontVariations: const [FontVariation('wght', 800)],
        color: color,
        height: 1.1,
      );

  static TextStyle satoshiCategoryPillSubtitle({Color? color}) => TextStyle(
        fontFamily: AppFonts.satoshi,
        fontSize: 13,
        fontVariations: const [FontVariation('wght', 500)],
        color: color,
        height: 1.1,
        letterSpacing: -0.3,
      );

  static TextStyle satoshiCategoryImagePillTitle({Color? color}) => TextStyle(
        fontFamily: AppFonts.satoshi,
        fontSize: 13,
        fontVariations: const [FontVariation('wght', 800)],
        color: color,
        height: 1.1,
      );

  static TextStyle satoshiCategoryImagePillSubtitle({Color? color}) =>
      TextStyle(
        fontFamily: AppFonts.satoshi,
        fontSize: 10,
        fontVariations: const [FontVariation('wght', 500)],
        color: color,
        height: 1.1,
      );

  static TextStyle satoshiBackText({Color? color}) => TextStyle(
        fontFamily: AppFonts.satoshi,
        fontSize: 19,
        fontVariations: const [FontVariation('wght', 800)],
        color: color,
        letterSpacing: -0.8,
      );

  static TextStyle satoshiScreenTitle({Color? color}) => TextStyle(
        fontFamily: AppFonts.satoshi,
        fontSize: 19,
        fontVariations: const [FontVariation('wght', 700)],
        color: color,
        letterSpacing: -0.8,
      );
}

class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.backgroundLight,
      colorScheme: const ColorScheme.light(
        primary: AppColors.primary,
        onPrimary: Colors.white,
        secondary: AppColors.secondary,
        onSecondary: Colors.white,
        surface: AppColors.surfaceLight,
        onSurface: AppColors.textPrimaryLight,
        error: AppColors.error,
      ),
      textTheme: TextTheme(
        titleLarge:
            AppTextTheme.titleLarge.copyWith(color: AppColors.textPrimaryLight),
        titleMedium: AppTextTheme.titleMedium
            .copyWith(color: AppColors.textPrimaryLight),
        bodyLarge:
            AppTextTheme.bodyLarge.copyWith(color: AppColors.textPrimaryLight),
        bodyMedium: AppTextTheme.bodyMedium
            .copyWith(color: AppColors.textSecondaryLight),
        labelLarge:
            AppTextTheme.labelLarge.copyWith(color: AppColors.textPrimaryLight),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.borderLight,
        thickness: 1,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.backgroundDark,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.primaryLight,
        onPrimary: AppColors.backgroundDark,
        secondary: AppColors.secondaryLight,
        onSecondary: AppColors.backgroundDark,
        surface: AppColors.surfaceDark,
        onSurface: AppColors.textPrimaryDark,
        error: AppColors.error,
      ),
      textTheme: TextTheme(
        titleLarge:
            AppTextTheme.titleLarge.copyWith(color: AppColors.textPrimaryDark),
        titleMedium:
            AppTextTheme.titleMedium.copyWith(color: AppColors.textPrimaryDark),
        bodyLarge:
            AppTextTheme.bodyLarge.copyWith(color: AppColors.textPrimaryDark),
        bodyMedium: AppTextTheme.bodyMedium
            .copyWith(color: AppColors.textSecondaryDark),
        labelLarge:
            AppTextTheme.labelLarge.copyWith(color: AppColors.textPrimaryDark),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.borderDark,
        thickness: 1,
      ),
    );
  }
}
