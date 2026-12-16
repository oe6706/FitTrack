import 'package:material_ui/material_ui.dart';

const Color orange = Color(0xFFFF7A1A);
const Color background = Color(0xFF101010);
const Color cardColor = Color(0xFF1E1E1E);

final ThemeData fitTrackTheme = ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: background,
  fontFamily: 'Arial',

  colorScheme: ColorScheme.fromSeed(
    seedColor: orange,
    brightness: Brightness.dark,
  ),

  appBarTheme: const AppBarTheme(
    backgroundColor: background,
    foregroundColor: Colors.white,
    elevation: 0,
    centerTitle: true,
  ),

  cardTheme: CardThemeData(
    color: cardColor,
    elevation: 0,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
  ),

  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: orange,
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  ),

  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: cardColor,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide.none,
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: const BorderSide(color: orange, width: 1.5),
    ),
  ),

  dividerTheme: const DividerThemeData(color: Colors.white24, thickness: 1),

  iconTheme: const IconThemeData(color: orange),
);
