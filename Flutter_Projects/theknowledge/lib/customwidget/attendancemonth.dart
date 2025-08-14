import 'package:flutter/material.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/utills/utills.dart';

Widget attendanceMonth({
  @required BuildContext? context,
  Color? clr,
  String? text,
}) {
  final utils = Utils(context!);
  return Card(
    elevation: 5,
    child: Container(
      height: utils.height(context, 0.1),
      width: utils.width(context, 0.45),
      decoration:
          BoxDecoration(color: clr, borderRadius: BorderRadius.circular(10)),
      child: Center(
        child: customText(
          context: context,
          text: "$text",
          fontSize: 20,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),
  );
}
