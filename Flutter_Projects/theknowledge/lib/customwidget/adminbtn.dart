import 'package:flutter/material.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/utills/utills.dart';

Widget adminbtn(
    {@required BuildContext? context,
    double? btnheight,
    double? btnwidth,
    String? text,
    Widget? widget,
    FontWeight? fontWeight,
    double? fontSize,
    Color? btnclr}) {
  final utils = Utils(context!);
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    // crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Container(
        height: btnheight == null
            ? utils.height(context, 0.07)
            : utils.height(context, btnheight),
        width: btnwidth == null
            ? utils.width(context, 0.3)
            : utils.width(context, btnwidth),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: btnclr ?? Colors.blue),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (text != null)
              customText(
                context: context,
                text: text,
                fontSize: fontSize ?? 20,
                fontWeight: fontWeight ?? FontWeight.w500,
              )
            else
              widget!
          ],
        ),
      ),
    ],
  );
}
