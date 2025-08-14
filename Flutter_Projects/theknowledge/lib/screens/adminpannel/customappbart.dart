import 'package:flutter/material.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/utills/utills.dart';

customAppBar({
  required BuildContext context,
  String? appbartxt,
}) {
  final utils = Utils(context);
  return Container(
    height: utils.height(context, 0.1),
    width: double.infinity,
    color: const Color.fromARGB(255, 96, 119, 97),
    child: Center(
      child: customText(
        context: context,
        text: appbartxt,
        textclr: Colors.white,
        fontSize: 25,
        fontWeight: FontWeight.w500,
      ),
    ),
  );
}
