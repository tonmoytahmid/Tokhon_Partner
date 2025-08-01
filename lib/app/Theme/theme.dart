import 'package:flutter/material.dart';

import 'colors.dart';
import 'typography.dart';

// Define colors

// Define theme
ThemeData lightThemeData(BuildContext context) {
  return ThemeData(
    useMaterial3: true,
    // Text theme
    textTheme: textTheme,
    // Primary color
    primaryColor: primaryColor,
    // Background color
    scaffoldBackgroundColor: whiteColor,
    // AppBar theme
    appBarTheme: const AppBarTheme(
      backgroundColor: whiteColor,
      centerTitle: false,
      titleTextStyle:
          TextStyle(color: secondaryColor), // Adjust the app bar title color
      elevation: 0,
      iconTheme:
          IconThemeData(color: secondaryColor), // Adjust the app bar icon color
    ),
    // Elevated button theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        minimumSize: const Size(double.infinity, 50),
      ),
    ),
    // Input decoration theme
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      filled: true,
      fillColor: lightGreyColor,
      enabledBorder: const OutlineInputBorder(
        borderSide: BorderSide(width: 0.50, color: strokeColor),
      ),
      border: const OutlineInputBorder(
        borderSide: BorderSide(width: 0.50, color: strokeColor),
      ),
      focusedBorder: const OutlineInputBorder(
        borderSide: BorderSide(width: 0.50, color: strokeColor),
      ),
      labelStyle: Theme.of(context)
          .textTheme
          .bodyMedium!
          .copyWith(color: darkGreyColor),
      hintStyle: Theme.of(context)
          .textTheme
          .bodyMedium!
          .copyWith(color: darkGreyColor),
    ),
    checkboxTheme: CheckboxThemeData(
        checkColor: WidgetStateProperty.all<Color>(Colors.black)),
    // Switch theme
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.all<Color>(whiteColor),
      trackColor: WidgetStateProperty.all<Color>(primaryColor),
    ),
    // Data table theme
    dataTableTheme: const DataTableThemeData(
      headingTextStyle:
          TextStyle(color: darkGreyColor), // Adjust the heading text color
      dataTextStyle:
          TextStyle(color: darkGreyColor), // Adjust the data text color
    ),
    // Progress indicator theme
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: darkGreyColor, // Adjust the progress indicator color
    ), tabBarTheme: TabBarThemeData(indicatorColor: primaryColor),
  );
}
