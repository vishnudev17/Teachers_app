import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:goethe_teachers_mobile_app/utils/colors.dart';

MaterialColor mycolor = const MaterialColor(
  0xFF558B2F,
  <int, Color>{
    50: Color(0xFFf8fde8),
    100: Color(0xFFeaf8b9),
    200: Color(0xFFdcf38b),
    300: Color(0xFFceef5d),
    400: Color(0xFFc0ea2e),
    500: Color(0xFFc0ea2e),
    600: Color(0xFFc0ea2e),
    700: Color(0xFFc0ea2e),
    800: Color(0xFFc0ea2e),
    900: Color(0xFFc0ea2e),
  },
);

final theme = ThemeData(
    primarySwatch: mycolor,
    fontFamily: 'Montserrat',
    // textTheme: GoogleFonts.montserratTextTheme(),
    textButtonTheme: TextButtonThemeData(
      style: ButtonStyle(
          textStyle: const MaterialStatePropertyAll(
              TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          backgroundColor: MaterialStateProperty.all(primaryColor),
          padding: MaterialStateProperty.all(const EdgeInsets.all(10)),
          shape: MaterialStateProperty.all(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
          foregroundColor: MaterialStateProperty.all(Colors.white),
          backgroundColor: MaterialStateProperty.all(primaryColor),
          minimumSize:
              MaterialStateProperty.all(const Size(double.infinity, 50)),
          padding: MaterialStateProperty.all(const EdgeInsets.all(15)),
          shape: MaterialStateProperty.all(
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)))),
    ),
    appBarTheme: const AppBarTheme(
        elevation: 0,
        backgroundColor: Colors.white,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.white,
          statusBarIconBrightness: Brightness.dark, // For Android (dark icons)
          statusBarBrightness: Brightness.light, // For iOS (dark icons)
        )));

final textFormFieldDecoration = InputDecoration(
    fillColor: textFieldGrey,
    filled: true,
    isDense: true,
    contentPadding: const EdgeInsets.all(15),
    focusedErrorBorder: OutlineInputBorder(
        borderSide: BorderSide.none, borderRadius: BorderRadius.circular(8)),
    errorBorder: OutlineInputBorder(
        borderSide: BorderSide.none, borderRadius: BorderRadius.circular(8)),
    enabledBorder: OutlineInputBorder(
        borderSide: BorderSide.none, borderRadius: BorderRadius.circular(8)),
    focusedBorder: OutlineInputBorder(
        borderSide: BorderSide.none, borderRadius: BorderRadius.circular(8)));
