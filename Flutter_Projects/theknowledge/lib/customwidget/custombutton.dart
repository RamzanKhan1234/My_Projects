import 'package:flutter/material.dart';
import 'package:theknowledge/utills/utills.dart';

Widget custombutton(
  BuildContext context,
  String? text,
) {
  return Container(
    height: Utils(context).height(context, 0.07),
    width: double.infinity,
    decoration: BoxDecoration(
      color: Colors.blue,
      borderRadius: BorderRadius.circular(10),
    ),
    child: Center(
      child: Text(
        text!,
        style: const TextStyle(
          color: Colors.white,
        ),
      ),
    ),
  );
}
