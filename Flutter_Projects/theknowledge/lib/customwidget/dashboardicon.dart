import 'package:flutter/material.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/utills/utills.dart';

Widget dashBoardIcon({
  @required BuildContext? context,
  String? text,
  String? imgpath,
}) {
  final utils = Utils(context!);
  return Card(
    child: Container(
      height: utils.height(context, 0.15),
      width: utils.width(context, 0.45),
      color: Colors.transparent,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            "$imgpath",
            height: 50,
            width: 50,
          ),
          Center(
            child: customText(
              context: context,
              text: "$text",
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    ),
  );
}
