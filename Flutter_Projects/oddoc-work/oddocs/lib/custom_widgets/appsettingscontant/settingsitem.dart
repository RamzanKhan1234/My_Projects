import 'package:flutter/material.dart';
import 'package:oddoc/custom_widgets/Constant/constant.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';

Widget appSettingList({
  required BuildContext context,
  String? imagepath,
  String? headingtext,
  String? detailtext,
  Widget? customwidget,
  Widget? widget,
}) {
  return Container(
    height: MediaQuery.sizeOf(context).height * 0.07,
    width: double.infinity,
    // width: MediaQuery.sizeOf(context).width * 0.03,
    color: const Color(0xffEBF7FF),
    // color: Colors.amber,
    child: Row(
      children: [
        Constants().widthboxconstant(context, 0.02),
        Image.asset("$imagepath"),
        Constants().widthboxconstant(context, 0.03),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            OdDocText(
              // textAlign: TextAlign.left,
              text: "$headingtext",
              fontweight: FontWeight.w400,
              fontsize: 14,
              clrtxt: const Color(0xff333333),
            ),
            if (detailtext != null && detailtext.isNotEmpty)
              OdDocText(
                // textAlign: TextAlign.left,
                text: detailtext,
                fontweight: FontWeight.w400,
                fontsize: 10,
                clrtxt: const Color(0xff7E7E7E),
              ),
          ],
        ),
        const Spacer(),
        Container(
          child: widget,
        ),
        Constants().widthboxconstant(context, 0.02),
      ],
    ),
  );
}
