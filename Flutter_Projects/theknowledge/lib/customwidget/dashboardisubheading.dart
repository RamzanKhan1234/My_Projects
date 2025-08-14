import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:theknowledge/customwidget/customtext.dart';

Widget dashBoardISubHeading({
  @required BuildContext? context,
  String? text,
}) {
  return customText(
    context: context,
    text: "$text",
    fontSize: 15,
  );
}
