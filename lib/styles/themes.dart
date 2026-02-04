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
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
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
      shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
      padding: WidgetStatePropertyAll(const EdgeInsets.all(8)),
    )
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: MyColors.inputBackground,
    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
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
  // elevatedButtonTheme: ElevatedButtonThemeData(
  //   style: ButtonStyle(
  //     backgroundColor: WidgetStatePropertyAll(MyColors.primary),
  //   )
  // )
);

final darkTheme = ThemeData(
  brightness: Brightness.dark,
  primaryColor: MyColors.primaryDark,
  scaffoldBackgroundColor: MyColors.backgroundDark,
  appBarTheme: AppBarTheme(
    backgroundColor: MyColors.backgroundDark,
    foregroundColor: MyColors.foregroundDark,
    elevation: 0,
    centerTitle: true,
    iconTheme: IconThemeData(color: MyColors.onPrimaryDark),
    titleTextStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: MyColors.onPrimaryDark),
  ),
  textTheme: const TextTheme(
    headlineSmall: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
    titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    bodyMedium: TextStyle(fontSize: 14),
    labelLarge: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
  ),
  cardTheme: CardThemeData(
    color: MyColors.surfaceDark,
    elevation: 6,
    margin: EdgeInsets.zero,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ButtonStyle(
      backgroundColor: WidgetStatePropertyAll(MyColors.primaryDark),
      foregroundColor: WidgetStatePropertyAll(MyColors.onPrimaryDark),
      shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
      padding: WidgetStatePropertyAll(const EdgeInsets.symmetric(vertical: 12, horizontal: 16)),
      elevation: WidgetStatePropertyAll(2),
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: ButtonStyle(
      side: WidgetStatePropertyAll(BorderSide(color: MyColors.onSurface.withOpacity(0.12))),
      foregroundColor: WidgetStatePropertyAll(MyColors.onSurface),
      shape: WidgetStatePropertyAll(RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
      padding: WidgetStatePropertyAll(const EdgeInsets.symmetric(vertical: 10, horizontal: 14)),
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: ButtonStyle(
      foregroundColor: WidgetStatePropertyAll(MyColors.primary),
      padding: WidgetStatePropertyAll(const EdgeInsets.symmetric(vertical: 8, horizontal: 12)),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: MyColors.inputBackgroundDark,
    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
    hintStyle: TextStyle(color: MyColors.onSurface.withOpacity(0.6)),
  ),
  sliderTheme: SliderThemeData(
    activeTrackColor: MyColors.secondaryDark,
    thumbColor: MyColors.secondaryDark,
    inactiveTrackColor: MyColors.onSurface.withOpacity(0.12),
    overlayColor: MyColors.secondaryDark.withOpacity(0.12),
  ),
  progressIndicatorTheme: ProgressIndicatorThemeData(color: MyColors.secondaryDark),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: MyColors.surfaceVariant,
    selectedItemColor: MyColors.primaryDark,
    unselectedItemColor: MyColors.onSurface.withOpacity(0.6),
    elevation: 8,
  ),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: MyColors.secondaryDark,
    foregroundColor: MyColors.onSecondaryDark,
    elevation: 6,
  ),
  dialogTheme: DialogThemeData(
    backgroundColor: MyColors.surfaceDark,
    titleTextStyle: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: MyColors.onSurfaceDark),
    contentTextStyle: TextStyle(color: MyColors.onSurfaceDark),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
  ),
  bottomSheetTheme: BottomSheetThemeData(
    backgroundColor: MyColors.surfaceDark,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
  ),
  chipTheme: ChipThemeData.fromDefaults(
    secondaryColor: MyColors.primaryDark,
    labelStyle: TextStyle(color: MyColors.onPrimaryDark),
    brightness: Brightness.dark,
  ).copyWith(
    backgroundColor: MyColors.surfaceVariant,
    selectedColor: MyColors.primaryDark,
    disabledColor: MyColors.onSurface.withOpacity(0.12),
  ),
  switchTheme: SwitchThemeData(
    thumbColor: WidgetStatePropertyAll(MyColors.primaryDark),
    trackColor: WidgetStatePropertyAll(MyColors.primaryDark.withValues(alpha: 0.5)),
  ),
  checkboxTheme: CheckboxThemeData(
    fillColor: WidgetStatePropertyAll(MyColors.primaryDark),
    checkColor: WidgetStatePropertyAll(MyColors.onPrimaryDark),
  ),
  radioTheme: RadioThemeData(
    fillColor: WidgetStatePropertyAll(MyColors.primaryDark),
  ),
  snackBarTheme: SnackBarThemeData(
    backgroundColor: MyColors.surfaceDark,
    contentTextStyle: TextStyle(color: MyColors.onSurface),
    behavior: SnackBarBehavior.floating,
  ),
  popupMenuTheme: PopupMenuThemeData(
    color: MyColors.surfaceDark,
    textStyle: TextStyle(color: MyColors.onSurface),
  ),
  listTileTheme: ListTileThemeData(
    tileColor: MyColors.listTileDark,
    iconColor: MyColors.onSurfaceDark,
    textColor: MyColors.onSurfaceDark,
    dense: false,

  ),

  dividerTheme: DividerThemeData(color: MyColors.onSurface.withOpacity(0.12), thickness: 1),
  scrollbarTheme: ScrollbarThemeData(
    thumbColor: WidgetStatePropertyAll(MyColors.onSurface.withOpacity(0.4)),
    trackColor: WidgetStatePropertyAll(MyColors.surfaceVariant.withOpacity(0.06)),
  ),
  // popupMenuTheme: PopupMenuThemeData(
  //   color: MyColors.surfaceDark,
  //   textStyle: TextStyle(color: MyColors.onSurface),
  // ),
  navigationRailTheme: NavigationRailThemeData(
    backgroundColor: MyColors.surfaceDark,
    selectedIconTheme: IconThemeData(color: MyColors.primaryDark),
    unselectedIconTheme: IconThemeData(color: MyColors.onSurface.withOpacity(0.7)),
  ),
  // progressIndicatorTheme: ProgressIndicatorThemeData(color: darkColorScheme.secondary),
  // Ensure default visual density & use Material 3 if your app uses it
  visualDensity: VisualDensity.adaptivePlatformDensity,
  useMaterial3: true,
);