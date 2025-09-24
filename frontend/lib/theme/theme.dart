import 'package:flutter/material.dart';

final ThemeData appTheme = ThemeData(
  primarySwatch: Colors.blue,
  brightness: Brightness.light,
  appBarTheme: AppBarTheme(
    backgroundColor: Colors.blue[700],
    foregroundColor: Colors.white,
    elevation: 4,
  ),
  floatingActionButtonTheme: FloatingActionButtonThemeData(
    backgroundColor: Colors.blue[700],
    foregroundColor: Colors.white,
  ),
  buttonTheme: ButtonThemeData(
    buttonColor: Colors.blue[700],
    textTheme: ButtonTextTheme.primary,
  ),
  textTheme: TextTheme(
    headlineLarge: TextStyle(fontSize: 32.0, fontWeight: FontWeight.bold, color: Colors.blue[900]),
    headlineMedium: TextStyle(fontSize: 28.0, fontWeight: FontWeight.bold, color: Colors.blue[900]),
    headlineSmall: TextStyle(fontSize: 24.0, fontWeight: FontWeight.bold, color: Colors.blue[900]),
    titleLarge: TextStyle(fontSize: 22.0, fontWeight: FontWeight.bold, color: Colors.blue[800]),
    titleMedium: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold, color: Colors.blue[800]),
    bodyLarge: TextStyle(fontSize: 16.0, color: Colors.black87),
    bodyMedium: TextStyle(fontSize: 14.0, color: Colors.black87),
    labelLarge: TextStyle(fontSize: 16.0, color: Colors.white),
  ),
  cardTheme: CardThemeData(
    elevation: 3,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
  ),
  inputDecorationTheme: InputDecorationTheme(
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: Colors.blue[700]!),
    ),
  ),
  colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.blue).copyWith(secondary: Colors.blueAccent[400]),
);
