import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

Widget customText({
  @required BuildContext? context,
  String? text,
  Color? textclr,
  double? fontSize,
  FontWeight? fontWeight,
}) {
  return Text(
    "$text",
    style: TextStyle(
      color: textclr,
      fontSize: fontSize,
      fontWeight: fontWeight,
    ),
  );
}
