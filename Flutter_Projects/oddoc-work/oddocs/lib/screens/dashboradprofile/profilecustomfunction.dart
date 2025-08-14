import 'package:flutter/material.dart';
import 'package:oddoc/custom_widgets/Constant/constant.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';

Widget dashBoardProfilei({
  required BuildContext context,
  String? firstimgpath,
  String? txt,
  String? secondimgpath,
}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Image.asset(
        "$firstimgpath",
      ),
      Constants().widthboxconstant(context, 0.03),
      OdDocText(
        text: "$txt",
        fontfamily: "Poppion",
        fontsize: 18,
        fontweight: FontWeight.w400,
        clrtxt: const Color(0xff333333),
      ),
      const Spacer(),
      Image.asset(
        "$secondimgpath",
      ),
    ],
  );
}
