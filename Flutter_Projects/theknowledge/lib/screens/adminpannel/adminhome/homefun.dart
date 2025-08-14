import 'package:flutter/material.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/utills/utills.dart';

Widget adminHome({
  @required BuildContext? context,
  String? imgpath,
  String? firsttxt,
  String? secondtxt,
  double? imgheight,
  double? imgwidth,
  Widget? widget,
}) {
  final utils = Utils(context!);
  return Container(
    height: utils.height(context, 0.18),
    width: utils.width(context, 0.11),
    decoration: BoxDecoration(
      color: Colors.green,
      borderRadius: BorderRadius.circular(10),
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          "$imgpath",
          height: imgheight ?? 50,
          width: imgwidth ?? 50,
          fit: BoxFit.fill,
        ),
        SizedBox(
          height: utils.height(context, 0.01),
        ),
        if (widget != null)
          widget
        else
          Column(
            children: [
              customText(
                context: context,
                text: firsttxt,
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ),
              customText(
                context: context,
                text: secondtxt,
                fontSize: 20,
                fontWeight: FontWeight.w500,
              ),
            ],
          )
      ],
    ),
  );
}
