import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import 'colors.dart';

class CustomTheme {
  // light theme
  static final lightTheme = ThemeData(
    drawerTheme: DrawerThemeData(backgroundColor: white),
    primaryColor: lightThemeColor,
    brightness: Brightness.light,
    // scaffoldBackgroundColor: ColorsManager.backgroundScaffold,
    // hintColor: ColorsManager.lightBlack,
    // cardColor: ColorsManager.gray,
    useMaterial3: true,
    textTheme: GoogleFonts.tajawalTextTheme(),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith<Color>(
        (states) => lightThemeColor,
      ),
    ),
    appBarTheme: AppBarTheme(
      centerTitle: true,
      // backgroundColor: ColorsManager.backgroundScaffold,
      scrolledUnderElevation: 0,
      titleTextStyle: TextStyle(
        fontWeight: FontWeight.w500,
        color: black,
        fontSize: 23, //20
      ),
      iconTheme: IconThemeData(color: lightThemeColor),
      elevation: 0,
      actionsIconTheme: IconThemeData(color: lightThemeColor),
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: white,
        statusBarIconBrightness: Brightness.dark,
      ),
    ),
  );

  // dark theme
  static final darkTheme = ThemeData(
    // cardColor: ColorsManager.background,
    hintColor: white,
    drawerTheme: DrawerThemeData(backgroundColor: black),
    primaryColor: darkThemeColor,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: black,
    useMaterial3: true,
    textTheme: GoogleFonts.tajawalTextTheme(),
    switchTheme: SwitchThemeData(
      trackColor: WidgetStateProperty.resolveWith<Color>(
        (states) => darkThemeColor,
      ),
    ),
    appBarTheme: AppBarTheme(
      centerTitle: true,
      backgroundColor: black,
      scrolledUnderElevation: 0,
      titleTextStyle: TextStyle(
        fontWeight: FontWeight.w500,
        color: white,
        fontSize: 23, //20
      ),
      iconTheme: IconThemeData(color: darkThemeColor),
      elevation: 0,
      actionsIconTheme: IconThemeData(color: darkThemeColor),
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor: black,
        statusBarIconBrightness: Brightness.light,
      ),
    ),
  );

  // colors
  static Color lightThemeColor = ColorsManager.appColor,
      white = Colors.white,
      black = Colors.black,
      darkThemeColor = ColorsManager.appColor;
}
