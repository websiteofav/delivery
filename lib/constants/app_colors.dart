import 'package:flutter/material.dart';

class AppColors {
  static const appBarGradient = LinearGradient(
    colors: [
      Color.fromARGB(255, 29, 201, 192),
      Color.fromARGB(255, 125, 221, 216),
    ],
    stops: [0.5, 1.0],
  );
  static const appBarGradient2 = LinearGradient(
    colors: [
      Color.fromARGB(255, 114, 226, 221),
      Color.fromARGB(255, 162, 236, 233),
    ],
    stops: [0.5, 1.0],
  );

  static const secondaryColor = Color.fromRGBO(255, 153, 0, 1);
  static const backgroundColor = Colors.white;
  static const Color greyBackgroundCOlor = Color(0xffebecee);
  static var selectedNavBarColor = Colors.cyan[800]!;
  static const unselectedNavBarColor = Colors.black87;
  static const Color black = Color.fromARGB(255, 0, 0, 0);
  static const Color black38 = Color.fromRGBO(0, 0, 0, 0.38);
  static const Color black12 = Color.fromRGBO(0, 0, 0, 0.122);

  static const Color white = Color.fromRGBO(255, 255, 255, 1);
  static const Color red = Color.fromRGBO(244, 67, 54, 1);
  static const Color success = Color.fromARGB(255, 76, 175, 80);
  static const Color yellow = Color.fromRGBO(255, 235, 59, 1);
}
