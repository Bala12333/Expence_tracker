import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


class ThemeProvider extends ChangeNotifier {
  bool isDarkMode = false;

  void toggleTheme() {
    isDarkMode = !isDarkMode;
    notifyListeners();
  }

  ThemeData get themeData {
    return isDarkMode
        ? ThemeData.dark().copyWith(
            primaryColor: Colors.tealAccent,
            textTheme: GoogleFonts.poppinsTextTheme(),
          )
        : ThemeData.light().copyWith(
            primaryColor: Colors.teal,
            textTheme: GoogleFonts.poppinsTextTheme(),
          );
  }
}
