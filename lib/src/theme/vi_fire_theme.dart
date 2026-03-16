import 'package:flutter/material.dart';

class ViFireTheme {
  const ViFireTheme._();

  static const Color porcelain = Color(0xFFFAFAFA);
  static const Color snow = Color(0xFFFFFFFF);
  static const Color orange = Color(0xFFFF5D22);
  static const Color red = Color(0xFFF9022C);
  static const Color text = Color(0xFF151515);
  static const Color textMuted = Color(0xFF5F6368);
  static const Color border = Color(0xFFF0F0F0);
  static const Color shadow = Color(0x1A3C1A16);

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [orange, red],
  );

  static ThemeData light() {
    const baseTextTheme = TextTheme(
      headlineSmall: TextStyle(
        fontSize: 30,
        fontWeight: FontWeight.w700,
        color: text,
        height: 1.1,
      ),
      titleLarge: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        color: text,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: text,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: textMuted,
        height: 1.5,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: textMuted,
        height: 1.45,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: textMuted,
      ),
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: snow,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: porcelain,
      colorScheme: const ColorScheme.light(
        primary: orange,
        onPrimary: snow,
        secondary: red,
        onSecondary: snow,
        surface: snow,
        onSurface: text,
        error: red,
        onError: snow,
      ),
      textTheme: baseTextTheme,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: porcelain,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        foregroundColor: text,
        titleTextStyle: baseTextTheme.titleLarge,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: snow,
        contentTextStyle: baseTextTheme.bodyMedium?.copyWith(color: text),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
      cardTheme: CardThemeData(
        color: snow,
        elevation: 0,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
      dividerColor: border,
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: snow,
        hintStyle: baseTextTheme.bodyLarge,
        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(28),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(28),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: orange, width: 1.2),
          borderRadius: BorderRadius.circular(28),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 22,
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: snow,
      ),
      extensions: const [
        ViFireThemeTokens(
          background: porcelain,
          surface: snow,
          border: border,
          text: text,
          textMuted: textMuted,
          shadow: shadow,
          primaryGradient: primaryGradient,
        ),
      ],
    );
  }
}

class ViFireThemeTokens extends ThemeExtension<ViFireThemeTokens> {
  const ViFireThemeTokens({
    required this.background,
    required this.surface,
    required this.border,
    required this.text,
    required this.textMuted,
    required this.shadow,
    required this.primaryGradient,
  });

  final Color background;
  final Color surface;
  final Color border;
  final Color text;
  final Color textMuted;
  final Color shadow;
  final LinearGradient primaryGradient;

  @override
  ViFireThemeTokens copyWith({
    Color? background,
    Color? surface,
    Color? border,
    Color? text,
    Color? textMuted,
    Color? shadow,
    LinearGradient? primaryGradient,
  }) {
    return ViFireThemeTokens(
      background: background ?? this.background,
      surface: surface ?? this.surface,
      border: border ?? this.border,
      text: text ?? this.text,
      textMuted: textMuted ?? this.textMuted,
      shadow: shadow ?? this.shadow,
      primaryGradient: primaryGradient ?? this.primaryGradient,
    );
  }

  @override
  ViFireThemeTokens lerp(
    covariant ThemeExtension<ViFireThemeTokens>? other,
    double t,
  ) {
    if (other is! ViFireThemeTokens) {
      return this;
    }

    return ViFireThemeTokens(
      background: Color.lerp(background, other.background, t) ?? background,
      surface: Color.lerp(surface, other.surface, t) ?? surface,
      border: Color.lerp(border, other.border, t) ?? border,
      text: Color.lerp(text, other.text, t) ?? text,
      textMuted: Color.lerp(textMuted, other.textMuted, t) ?? textMuted,
      shadow: Color.lerp(shadow, other.shadow, t) ?? shadow,
      primaryGradient: primaryGradient,
    );
  }
}
