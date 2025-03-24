import 'package:flutter/material.dart';

//Color colorSchemeSeed = const Color.fromARGB(255, 0xFF, 0xC7, 0x00);
Color colorSchemeSeed = const Color.fromARGB(255, 0xFD, 0x7D, 0x00);

InputDecorationTheme inputDecorationTheme = InputDecorationTheme(
  border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(15),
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
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(20)),
  ),
);

CardTheme darkCardTheme = cardTheme.copyWith(
  color: const Color.fromARGB(255, 39, 39, 37),
);

SearchBarThemeData searchBarTheme = const SearchBarThemeData(
  backgroundColor: WidgetStatePropertyAll(
    Color.fromARGB(255, 255, 237, 247),
  ),
);

SearchBarThemeData darkSearchBarTheme = const SearchBarThemeData(
  backgroundColor: WidgetStatePropertyAll(
    Color.fromARGB(255, 39, 39, 37),
  ),
);

BottomAppBarTheme bottomAppBarTheme = const BottomAppBarTheme(
  color: Color.fromARGB(255, 255, 237, 247),
);

BottomAppBarTheme darkBottomAppBarTheme = const BottomAppBarTheme(
  color: Color.fromARGB(255, 39, 39, 37),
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
  searchBarTheme: searchBarTheme,
  bottomAppBarTheme: bottomAppBarTheme,
  // scaffoldBackgroundColor: Colors.black,
);

ThemeData darkTheme = ThemeData(
  useMaterial3: true,
  colorSchemeSeed: colorSchemeSeed,
  brightness: Brightness.dark,
  fontFamily: 'Poppins',
  scaffoldBackgroundColor: Colors.black,
  inputDecorationTheme: inputDecorationTheme,
  elevatedButtonTheme: elevatedButtonTheme,
  textButtonTheme: textButtonTheme,
  iconTheme: iconTheme,
  cardTheme: darkCardTheme,
  searchBarTheme: darkSearchBarTheme,
  bottomAppBarTheme: darkBottomAppBarTheme, dialogTheme: DialogThemeData(backgroundColor: const Color.fromARGB(255, 39, 39, 37)),
);
