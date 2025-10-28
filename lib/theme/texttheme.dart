import 'package:flutter/material.dart';

TextStyle textStyle({
  required double? fontSize,
  required FontWeight? fontWeight,
  Color color = Colors.black,
}) {
  return TextStyle(fontSize: fontSize, fontWeight: fontWeight, color: color);
}
