import 'package:flutter/material.dart';
import 'app_theme_colors.dart';

abstract final class AppTheme {
  static ThemeData get lightTheme => _theme(Brightness.light);
  static ThemeData get darkTheme => _theme(Brightness.dark);

  static ThemeData _theme(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    final scheme = ColorScheme.fromSeed(seedColor: AppColors.primary, brightness: brightness).copyWith(
      primary: dark ? const Color(0xFF87B5FF) : AppColors.primary,
      onPrimary: dark ? const Color(0xFF092657) : Colors.white,
      surface: dark ? const Color(0xFF172131) : Colors.white,
      onSurface: dark ? const Color(0xFFF1F5FC) : AppColors.ink,
      onSurfaceVariant: dark ? const Color(0xFFB0BFD3) : AppColors.muted,
      primaryContainer: dark ? const Color(0xFF203B63) : AppColors.soft,
      onPrimaryContainer: dark ? const Color(0xFFD8E7FF) : AppColors.primaryDark,
      outlineVariant: dark ? const Color(0xFF34435C) : AppColors.border,
      error: dark ? const Color(0xFFFFB4AB) : AppColors.danger,
    );
    final background = dark ? const Color(0xFF0D1624) : AppColors.background;
    final base = ThemeData(useMaterial3: true, fontFamily: 'Inter', colorScheme: scheme, brightness: brightness);
    return base.copyWith(
      scaffoldBackgroundColor: background,
      appBarTheme: AppBarThemeData(backgroundColor: background, foregroundColor: scheme.onSurface,
        centerTitle: true, elevation: 0, scrolledUnderElevation: 0, surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(fontFamily: 'Inter',fontWeight: FontWeight.w700,fontSize: 18,color: scheme.onSurface)),
      filledButtonTheme: FilledButtonThemeData(style: FilledButton.styleFrom(
        minimumSize: const Size(88,50), backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)),
        textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600))),
      outlinedButtonTheme: OutlinedButtonThemeData(style: OutlinedButton.styleFrom(
        minimumSize: const Size(88,50), foregroundColor: scheme.primary, side: BorderSide(color: scheme.outlineVariant),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13)), textStyle: const TextStyle(fontWeight: FontWeight.w600))),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true, fillColor: scheme.surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        labelStyle: TextStyle(color: scheme.onSurfaceVariant), hintStyle: TextStyle(color: scheme.onSurfaceVariant),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(13), borderSide: BorderSide(color: scheme.outlineVariant)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(13), borderSide: BorderSide(color: scheme.outlineVariant)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(13), borderSide: BorderSide(color: scheme.primary,width: 1.5))),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: scheme.surface, elevation: 0, height: 70,
        indicatorColor: scheme.primaryContainer,
        labelTextStyle: WidgetStateProperty.resolveWith((states) => TextStyle(
          fontSize: 11, fontWeight: states.contains(WidgetState.selected) ? FontWeight.w700 : FontWeight.w500,
          color: states.contains(WidgetState.selected) ? scheme.primary : scheme.onSurfaceVariant))),
      dividerTheme: DividerThemeData(color: scheme.outlineVariant, thickness: 1),
      textTheme: base.textTheme.copyWith(
        headlineMedium: TextStyle(fontSize: 30,height: 1.16,color: scheme.onSurface,fontWeight: FontWeight.w700),
        headlineSmall: TextStyle(fontSize: 24,height: 1.2,color: scheme.onSurface,fontWeight: FontWeight.w700),
        titleLarge: TextStyle(fontSize: 21,height: 1.3,color: scheme.onSurface,fontWeight: FontWeight.w700),
        titleMedium: TextStyle(fontSize: 16,color: scheme.onSurface,fontWeight: FontWeight.w600),
        titleSmall: TextStyle(fontSize: 13,color: scheme.onSurface,fontWeight: FontWeight.w600),
        bodyMedium: TextStyle(fontSize: 14,height: 1.5,color: scheme.onSurface),
        bodySmall: TextStyle(fontSize: 12,height: 1.5,color: scheme.onSurfaceVariant)),
    );
  }
}
