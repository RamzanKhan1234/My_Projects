import 'package:flutter/material.dart';
import 'package:oddoc/custom_widgets/Constant/constant.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';

Widget dateAndTimeScreenvi({
  required BuildContext context,
  String? time,
  String? month,
}) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      OdDocText(
        text: "$time",
        clrtxt: const Color(0xff4D4747),
        fontsize: 12,
        fontweight: FontWeight.w400,
      ),
      OdDocText(
        text: "$month",
        clrtxt: const Color(0xff4D4747),
        fontsize: 12,
        fontweight: FontWeight.w400,
      ),
    ],
  );
}

Widget dataandtimefullvi({required BuildContext context}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Constants().widthboxconstant(context, 0.07),
      dateAndTimeScreenvi(context: context, time: "5", month: "oct"),
      Constants().widthboxconstant(context, 0.07),
      dateAndTimeScreenvi(context: context, time: "6", month: "oct"),
      Constants().widthboxconstant(context, 0.07),
      dateAndTimeScreenvi(context: context, time: "7", month: "oct"),
      Constants().widthboxconstant(context, 0.07),
      dateAndTimeScreenvi(context: context, time: "8", month: "oct"),
      Constants().widthboxconstant(context, 0.07),
      dateAndTimeScreenvi(context: context, time: "9", month: "oct"),
      Constants().widthboxconstant(context, 0.07),
      dateAndTimeScreenvi(context: context, time: "10", month: "oct"),
      Constants().widthboxconstant(context, 0.07),
      dateAndTimeScreenvi(context: context, time: "11", month: "oct"),
      Constants().widthboxconstant(context, 0.07),
      dateAndTimeScreenvi(context: context, time: "12", month: "oct"),
      Constants().widthboxconstant(context, 0.03),
      Container(
        height: MediaQuery.sizeOf(context).height * 0.15,
        width: MediaQuery.sizeOf(context).width * 0.15,
        decoration: const BoxDecoration(
            shape: BoxShape.circle, color: Color(0xff46ADF9)),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            OdDocText(
              text: "13",
              clrtxt: Color(0xffFFFFFF),
              fontsize: 12,
              fontweight: FontWeight.w400,
            ),
            OdDocText(
              text: "oct",
              clrtxt: Color(0xffFFFFFF),
              fontsize: 12,
              fontweight: FontWeight.w400,
            ),
          ],
        ),
      ),
      Constants().widthboxconstant(context, 0.03),
      dateAndTimeScreenvi(context: context, time: "14", month: "oct"),
      Constants().widthboxconstant(context, 0.07),
      dateAndTimeScreenvi(context: context, time: "15", month: "oct"),
      Constants().widthboxconstant(context, 0.07),
      dateAndTimeScreenvi(context: context, time: "16", month: "oct"),
      Constants().widthboxconstant(context, 0.07),
      dateAndTimeScreenvi(context: context, time: "17", month: "oct"),
      Constants().widthboxconstant(context, 0.07),
      dateAndTimeScreenvi(context: context, time: "18", month: "oct"),
      Constants().widthboxconstant(context, 0.07),
      dateAndTimeScreenvi(context: context, time: "19", month: "oct"),
      Constants().widthboxconstant(context, 0.07),
      dateAndTimeScreenvi(context: context, time: "20", month: "oct"),
      Constants().widthboxconstant(context, 0.07),
      dateAndTimeScreenvi(context: context, time: "21", month: "oct"),
    ],
  );
}

Widget dataAndTimeSelection({
  required BuildContext context,
  String? time,
  Color? txtclr,
  Color? boxclr,
}) {
  return Container(
    height: MediaQuery.sizeOf(context).height * 0.04,
    width: MediaQuery.sizeOf(context).width * 0.45,
    decoration: BoxDecoration(
      color: boxclr ?? const Color(0xffEDEDED),
      borderRadius: BorderRadius.circular(5),
    ),
    child: Center(
      child: OdDocText(
        text: "$time",
        clrtxt: txtclr ?? const Color(0xff4D4D4D),
        fontsize: 12,
        fontweight: FontWeight.w400,
      ),
    ),
  );
}
