import 'package:flutter/material.dart';

class AppFonts {
  static const String sfProDisplay = 'SF Pro Display';
  static const String roboto = 'Roboto';

  static const TextStyle body = TextStyle(
    fontFamily: sfProDisplay,
    fontWeight: FontWeight.w400,
    fontSize: 17.0,
    height: 22.0 / 17.0,
    letterSpacing: 0.59,
  );

  static const TextStyle robotoRegular = TextStyle(
    fontFamily: roboto,
    fontWeight: FontWeight.w400,
    fontSize: 18.0,
    height: 24.0 / 18.0,
    letterSpacing: 0.0,
  );

  static const TextStyle robotoRegular22 = TextStyle(
    fontFamily: roboto,
    fontWeight: FontWeight.w400,
    fontSize: 22.0,
    height: 28.0 / 22.0,
    letterSpacing: 0.0,
  );

  static const TextStyle robotoRegular16 = TextStyle(
    fontFamily: roboto,
    fontWeight: FontWeight.w400,
    fontSize: 16.0,
    height: 20.0 / 16.0,
    letterSpacing: 0.0,
  );
}
