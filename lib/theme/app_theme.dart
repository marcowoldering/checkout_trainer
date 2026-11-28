import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// Palette derived from the neon app icon: deep board black with
/// neon red (doubles), neon green (trebles) and amber (points & highlights).
class AppColors {
  // Surfaces
  static const Color deepBlack = Color(0xFF0A0A0C);
  static const Color richBlack = Color(0xFF141417);
  static const Color charcoal = Color(0xFF1D1D22);
  static const Color gunmetal = Color(0xFF2C2C33);

  // Accents
  static const Color crimsonRed = Color(0xFFF2364E);
  static const Color emeraldGreen = Color(0xFF1FD39A);
  static const Color amberGold = Color(0xFFF7B32B);
  static const Color skyBlue = Color(0xFF4EA8FF);
  static const Color violet = Color(0xFFA78BFA);

  // Text
  static const Color pureWhite = Color(0xFFF6F5F2);
  static const Color softWhite = Color(0xFFB9B9C2);
  static const Color mutedGrey = Color(0xFF8C8C96);
  static const Color faintGrey = Color(0xFF55555E);

  static const LinearGradient crimsonGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFFF4D63), Color(0xFFD9203A)],
  );

  static Color forDart(String dart) {
    final d = dart.toUpperCase();
    if (d == 'BULL' || d.startsWith('D')) return crimsonRed;
    if (d.startsWith('T')) return emeraldGreen;
    if (d == '25') return amberGold;
    return softWhite;
  }

  static Color forMastery(String level) {
    switch (level) {
      case 'Mastered':
        return emeraldGreen;
      case 'Learning':
        return amberGold;
      case 'Struggling':
        return crimsonRed;
      default:
        return faintGrey;
    }
  }
}

class AppText {
  static const String family = 'Chivo';
  static const List<FontFeature> tabular = [FontFeature.tabularFigures()];

  static const TextStyle largeTitle = TextStyle(
    fontFamily: family,
    fontSize: 32,
    fontWeight: FontWeight.w800,
    color: AppColors.pureWhite,
    letterSpacing: -0.5,
    height: 1.1,
  );

  static const TextStyle title = TextStyle(
    fontFamily: family,
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: AppColors.pureWhite,
  );

  static const TextStyle headline = TextStyle(
    fontFamily: family,
    fontSize: 17,
    fontWeight: FontWeight.w700,
    color: AppColors.pureWhite,
  );

  static const TextStyle body = TextStyle(
    fontFamily: family,
    fontSize: 15,
    color: AppColors.softWhite,
    height: 1.35,
  );

  static const TextStyle caption = TextStyle(
    fontFamily: family,
    fontSize: 13,
    color: AppColors.mutedGrey,
  );

  static const TextStyle overline = TextStyle(
    fontFamily: family,
    fontSize: 12,
    fontWeight: FontWeight.w700,
    color: AppColors.mutedGrey,
    letterSpacing: 1.4,
  );

  static TextStyle number(double size, {Color color = AppColors.pureWhite, FontWeight weight = FontWeight.w900}) =>
      TextStyle(
        fontFamily: family,
        fontSize: size,
        fontWeight: weight,
        color: color,
        fontFeatures: tabular,
        height: 1.0,
      );
}

class AppTheme {
  static ThemeData get darkTheme {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      fontFamily: AppText.family,
    );
    return base.copyWith(
      scaffoldBackgroundColor: AppColors.deepBlack,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.crimsonRed,
        secondary: AppColors.amberGold,
        tertiary: AppColors.emeraldGreen,
        surface: AppColors.richBlack,
        onSurface: AppColors.pureWhite,
        onPrimary: AppColors.pureWhite,
        onSecondary: AppColors.deepBlack,
        outline: AppColors.gunmetal,
      ),
      textTheme: base.textTheme.apply(
        fontFamily: AppText.family,
        bodyColor: AppColors.pureWhite,
        displayColor: AppColors.pureWhite,
      ),
      pageTransitionsTheme: const PageTransitionsTheme(builders: {
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        TargetPlatform.android: FadeForwardsPageTransitionsBuilder(),
      }),
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.richBlack,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: AppColors.gunmetal),
        ),
        titleTextStyle: AppText.title,
        contentTextStyle: AppText.body,
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.richBlack,
        surfaceTintColor: Colors.transparent,
        showDragHandle: true,
        dragHandleColor: AppColors.gunmetal,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: AppColors.charcoal,
        contentTextStyle: AppText.body.copyWith(color: AppColors.pureWhite),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: AppColors.amberGold,
        selectionColor: Color(0x55F7B32B),
        selectionHandleColor: AppColors.amberGold,
      ),
      dividerTheme: const DividerThemeData(color: AppColors.gunmetal, thickness: 1, space: 1),
      iconTheme: const IconThemeData(color: AppColors.pureWhite),
      cupertinoOverrideTheme: const CupertinoThemeData(
        brightness: Brightness.dark,
        primaryColor: AppColors.amberGold,
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.all(AppColors.pureWhite),
        trackColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected) ? AppColors.emeraldGreen : AppColors.gunmetal,
        ),
        trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
      ),
      sliderTheme: const SliderThemeData(
        activeTrackColor: AppColors.amberGold,
        inactiveTrackColor: AppColors.gunmetal,
        thumbColor: AppColors.pureWhite,
        overlayColor: Color(0x33F7B32B),
        valueIndicatorColor: AppColors.charcoal,
        valueIndicatorTextStyle: TextStyle(fontFamily: AppText.family, color: AppColors.pureWhite),
        trackHeight: 4,
      ),
    );
  }
}
