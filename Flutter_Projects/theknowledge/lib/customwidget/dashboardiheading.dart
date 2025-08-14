import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:theknowledge/customwidget/customtext.dart';

Widget dashBoardIHeading({
  @required BuildContext? context,
  String? text,
}) {
  return customText(
    context: context,
    text: "$text",
    fontSize: 20,
    fontWeight: FontWeight.w600,
  );
}
