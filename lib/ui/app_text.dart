import 'package:flutter/material.dart';
import 'package:flutter_pract/utils/font.dart';

Widget AppText({
  required String text,
  double? fontSize,
  FontWeight? fontWeight,
  Color? color,
  dynamic colorsPalatte,
  fontfamily,
}) {
  return Text(
    text,
    style: TextStyle(
      fontSize: fontSize ?? 20,
      fontWeight: fontWeight ?? FontWeight.w500,
      color: color ?? colorsPalatte,
      fontFamily: fontfamily ?? AppFont.primaryfont,
    ),
  );
}
