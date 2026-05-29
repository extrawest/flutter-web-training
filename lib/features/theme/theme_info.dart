import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const Color _cherryRed = Color(0xFFE8001D);
const Color _brandPrimary = Color(0xFF6366F1);
const Color _brandSecondary = Color(0xFF818CF8);

const ColorScheme _lightColorScheme = ColorScheme(
  brightness: Brightness.light,
  primary: _brandPrimary,
  onPrimary: Colors.white,
  secondary: _brandSecondary,
  onSecondary: Colors.white,
  error: _cherryRed,
  onError: Colors.white,
  surface: Color(0xFFF4F6FA),
  onSurface: Color(0xFF1E293B),
  surfaceContainerHighest: Color(0xFFFFFFFF),
  onSurfaceVariant: Color(0xFF64748B),
  outline: Color(0x331E293B),
);

const ColorScheme _darkColorScheme = ColorScheme(
  brightness: Brightness.dark,
  primary: _brandSecondary,
  onPrimary: Color(0xFF0F1117),
  secondary: _brandPrimary,
  onSecondary: Colors.white,
  error: _cherryRed,
  onError: Colors.white,
  surface: Color(0xFF0F1117),
  onSurface: Color(0xFFE2E8F0),
  surfaceContainerHighest: Color(0xFF1A1D26),
  onSurfaceVariant: Color(0xFF94A3B8),
  outline: Color(0x33E2E8F0),
);

ThemeData _buildTheme({required ColorScheme colorScheme}) {
  final textTheme = GoogleFonts.interTextTheme(
    ThemeData(brightness: colorScheme.brightness).textTheme,
  );

  final dividerColor = colorScheme.onSurface.withValues(alpha: 0.1);

  return ThemeData(
    useMaterial3: true,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: colorScheme.surface,
    textTheme: textTheme,
    appBarTheme: AppBarTheme(
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      backgroundColor: colorScheme.surface,
      foregroundColor: colorScheme.onSurface,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w600,
        color: colorScheme.onSurface,
      ),
    ),
    cardTheme: CardThemeData(
      color: colorScheme.surfaceContainerHighest,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: dividerColor),
      ),
    ),
    dividerTheme: DividerThemeData(
      color: dividerColor,
      thickness: 1,
      space: 1,
    ),
    drawerTheme: DrawerThemeData(
      backgroundColor: colorScheme.surface,
      surfaceTintColor: Colors.transparent,
    ),
    listTileTheme: ListTileThemeData(
      iconColor: colorScheme.onSurfaceVariant,
      textColor: colorScheme.onSurface,
    ),
    scrollbarTheme: ScrollbarThemeData(
      thumbVisibility: WidgetStateProperty.resolveWith((states) {
        return states.contains(WidgetState.hovered) ||
            states.contains(WidgetState.dragged);
      }),
      trackVisibility: WidgetStateProperty.all(false),
      thickness: WidgetStateProperty.all(6),
      radius: const Radius.circular(8),
      crossAxisMargin: 2,
      mainAxisMargin: 4,
      interactive: true,
      thumbColor: WidgetStateProperty.resolveWith((states) {
        final opacity = states.contains(WidgetState.hovered) ? 0.35 : 0.2;
        return colorScheme.onSurface.withValues(alpha: opacity);
      }),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: colorScheme.primary,
      foregroundColor: colorScheme.onPrimary,
    ),
  );
}

final ThemeData lightTheme = _buildTheme(colorScheme: _lightColorScheme);
final ThemeData darkTheme = _buildTheme(colorScheme: _darkColorScheme);
