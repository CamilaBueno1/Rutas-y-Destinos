import 'package:material_ui/material_ui.dart';

const clayBackground = Color(0xFFF3EFE6);
const claySurface = Color(0xFFFAF7F0);
const clayShadow = Color(0xFFE3DDD1);
const liquidWhite = Color(0xCFFFFFFF);
const liquidHighlight = Color(0xEFFFFFFF);
const liquidShadow = Color(0x4A9AAFA9);
const espresso = Color(0xFF2C1E16);
const terracotta = Color(0xFFB86B43);
const darkTerracotta = Color(0xFF854425);

final _scheme = ColorScheme.fromSeed(seedColor: terracotta).copyWith(
  primary: darkTerracotta,
  onPrimary: Colors.white,
  surface: claySurface,
  onSurface: espresso,
  onSurfaceVariant: const Color(0xFF66574D),
);

final appTheme = ThemeData(
  colorScheme: _scheme,
  scaffoldBackgroundColor: clayBackground,
);
