import 'package:flutter/material.dart';

//Color colorSchemeSeed = const Color.fromARGB(255, 0xFF, 0xC7, 0x00);
Color colorSchemeSeed = const Color.fromARGB(255, 0xFD, 0x7D, 0x00);

InputDecorationTheme inputDecorationTheme = InputDecorationTheme(
  border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: const BorderSide(color: Color.fromARGB(255, 70, 70, 70)),
  ),
);

ElevatedButtonThemeData elevatedButtonTheme = ElevatedButtonThemeData(
  style: ButtonStyle(
    minimumSize: WidgetStateProperty.all(const Size(100, 50)),
    backgroundColor: WidgetStateProperty.all(colorSchemeSeed),
    foregroundColor: const WidgetStatePropertyAll(Colors.white),
  ),
);

TextButtonThemeData textButtonTheme = TextButtonThemeData(
  style: ButtonStyle(
    foregroundColor: WidgetStateProperty.all(colorSchemeSeed), //changed to blue
  ),
);

IconThemeData iconTheme = IconThemeData(color: colorSchemeSeed);

CardTheme cardTheme = const CardTheme(
  elevation: 0,
);

ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  colorSchemeSeed: colorSchemeSeed,
  brightness: Brightness.light,
  fontFamily: 'Poppins',
  inputDecorationTheme: inputDecorationTheme,
  elevatedButtonTheme: elevatedButtonTheme,
  textButtonTheme: textButtonTheme,
  iconTheme: iconTheme,
  cardTheme: cardTheme,
);

ThemeData darkTheme = ThemeData(
  useMaterial3: true,
  colorSchemeSeed: colorSchemeSeed,
  brightness: Brightness.dark,
  fontFamily: 'Poppins',
  scaffoldBackgroundColor: const Color(0xFF0A0A0A),
  inputDecorationTheme: inputDecorationTheme,
  elevatedButtonTheme: elevatedButtonTheme,
  textButtonTheme: textButtonTheme,
  iconTheme: iconTheme,
  cardTheme: cardTheme,
);
