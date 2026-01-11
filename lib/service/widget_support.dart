import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class AppWidget {
  static TextStyle HeadLineTextfieldStyle(double textsize) {
    return TextStyle(
      color: Colors.black,
      fontSize: textsize,
      fontWeight: FontWeight.bold,
    );
  }

  static TextStyle SimpleTextfieldStyle() {
    return TextStyle(
      color: Colors.black38,
      fontSize: 18.0,
      fontWeight: FontWeight.w500,
    );
  }

  static TextStyle NormalTextfieldStyle(double textsize) {
    return TextStyle(
      color: Colors.black,
      fontSize: textsize,
      fontWeight: FontWeight.w500,
    );
  }

  static TextStyle slowSimpleTextfieldStyle() {
    return TextStyle(
      color: Colors.black38,
      fontSize: 16.0,
      fontWeight: FontWeight.w500,
    );
  }

  static TextStyle WhiteTextfieldStyle(double textsize) {
    return TextStyle(
      color: Colors.white,
      fontSize: textsize,
      fontWeight: FontWeight.bold,
    );
  }

  static TextStyle differentWhiteTextfieldStyle() {
    return TextStyle(
      color: Colors.white54,
      fontSize: 18.0,
      fontWeight: FontWeight.w500,
    );
  }
}
