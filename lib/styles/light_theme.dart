import 'package:flutter/material.dart';
import 'package:igno/styles/colors.dart';

final lightTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: MyColors.primary),
  primaryColor: MyColors.primary,
  scaffoldBackgroundColor: MyColors.background,
  appBarTheme: AppBarTheme(
    backgroundColor: MyColors.primary,
    foregroundColor: MyColors.onPrimary,
    elevation: 0,
    centerTitle: true,
  ),
  textTheme: const TextTheme(
    headlineSmall: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
    titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    bodyMedium: TextStyle(fontSize: 14),
    labelLarge: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
  ),
  cardTheme: CardThemeData(
    color: MyColors.surface,
    elevation: 4,
    margin: EdgeInsets.zero,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: MyColors.onSurface, width: 2)),
    clipBehavior: Clip.hardEdge,
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ButtonStyle(
      backgroundColor: WidgetStatePropertyAll(MyColors.primary),
      foregroundColor: WidgetStatePropertyAll(MyColors.onPrimary),
      shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
      padding: WidgetStatePropertyAll(const EdgeInsets.symmetric(vertical: 12, horizontal: 16)),
    ),
  ),
  iconButtonTheme: IconButtonThemeData(
    style: ButtonStyle(
      backgroundColor: WidgetStatePropertyAll(MyColors.primary),
      foregroundColor: WidgetStatePropertyAll(MyColors.onPrimary),
      shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(8), side: BorderSide(color: MyColors.onSurface, width: 2))),
      padding: WidgetStatePropertyAll(const EdgeInsets.all(8)),
    )
  ),
  inputDecorationTheme: InputDecorationTheme(
    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: MyColors.onSurface, width: 2)),
    activeIndicatorBorder: BorderSide(color: MyColors.onSurface, width: 2),
    filled: true,
    isDense: true,
    fillColor: MyColors.inputBackground,
    contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Color.fromARGB(255, 254, 187, 17), width: 2)),
  ),
  sliderTheme: SliderThemeData(
    activeTrackColor: MyColors.accent,
    thumbColor: MyColors.accent,
  ),
  progressIndicatorTheme: ProgressIndicatorThemeData(color: MyColors.accent),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: MyColors.surfaceVariant,
    selectedItemColor: MyColors.primary,
    unselectedItemColor: MyColors.onSurface.withOpacity(0.6),
  ),
  listTileTheme: ListTileThemeData(
    // dense: true,
    contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
    style: ListTileStyle.drawer,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: MyColors.onSurface, width: 2)),
    tileColor: MyColors.background,
    textColor: MyColors.onSurface,
    iconColor: MyColors.onSurface,
  ),
  // elevatedButtonTheme: ElevatedButtonThemeData(
  //   style: ButtonStyle(
  //     backgroundColor: WidgetStatePropertyAll(MyColors.primary),
  //   )
  // )
);

