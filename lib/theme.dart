import 'package:flutter/material.dart';

//Color colorSchemeSeed = const Color.fromARGB(255, 0xFF, 0xC7, 0x00);
Color colorSchemeSeed = const Color.fromARGB(255, 0xFD, 0x7D, 0x00);

InputDecorationTheme inputDecorationTheme = InputDecorationTheme(
  fillColor: const Color(0xFFD9D9D9),
  filled: true,
  hintStyle: TextStyle(color: Colors.grey[600]),
  contentPadding: EdgeInsets.zero,
  suffixIconColor: Colors.grey[800],
  border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(10),
    borderSide: BorderSide.none,
  ),
  labelStyle: TextStyle(
    color: Colors.grey[800],
    backgroundColor: const Color(0xFFD9D9D9),
  ),
);
// InputDecorationTheme darkInputDecorationTheme = inputDecorationTheme.copyWith(
//   fillColor: Colors.grey[800],
//   floatingLabelStyle: TextStyle(
//     backgroundColor: Colors.grey[800],
//   ),
// );

ElevatedButtonThemeData elevatedButtonTheme = ElevatedButtonThemeData(
  style: ButtonStyle(
    minimumSize: WidgetStateProperty.all(const Size.fromHeight(60)),
    backgroundColor: WidgetStateProperty.all(colorSchemeSeed),
    foregroundColor: const WidgetStatePropertyAll(Colors.white),
  ),
);

TextButtonThemeData textButtonTheme = TextButtonThemeData(
  style: ButtonStyle(
    foregroundColor:
        WidgetStateProperty.all(colorSchemeSeed), //changed to blue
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
  scaffoldBackgroundColor: const Color(0xFF0A0A0A),
  inputDecorationTheme: inputDecorationTheme,
  elevatedButtonTheme: elevatedButtonTheme,
  textButtonTheme: textButtonTheme,
  iconTheme: iconTheme,
  cardTheme: cardTheme,
);
// ThemeData darkTheme = ThemeData(
//     useMaterial3: true,
//     brightness: Brightness.dark,
//     inputDecorationTheme: darkInputDecorationTheme);
