import 'package:flutter/material.dart';
import 'package:oddoc/custom_widgets/Constant/constant.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';

Widget buildChatListItem({
  required BuildContext context,
  String? hedading,
  String? detals,
  Color? detailsclr,
  Color? datecolor,
  String? datetext,
  Color? containerclr,
}) {
  return SizedBox(
    height: MediaQuery.sizeOf(context).height * 0.1,
    child: Row(
      children: [
        Container(
          width: MediaQuery.sizeOf(context).width * 0.15,
          height: MediaQuery.sizeOf(context).height * 0.15,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage("Assets/images/chats/chatsi.png"),
            ),
          ),
        ),
        Constants().widthboxconstant(context, 0.01),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            OdDocText(
              text: "$hedading",
              clrtxt: const Color(0xff403C3C),
              fontsize: 16,
              fontweight: FontWeight.w500,
            ),
            OdDocText(
              text: "$detals",
              clrtxt: detailsclr,
              fontsize: 12,
              fontweight: FontWeight.w400,
            ),
          ],
        ),
        const Spacer(),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            OdDocText(
              text: "$datetext",
              clrtxt: datecolor,
              fontsize: 12,
              fontweight: FontWeight.w400,
            ),
            Container(
              height: MediaQuery.sizeOf(context).height * 0.04,
              width: MediaQuery.sizeOf(context).width * 0.04,
              decoration: BoxDecoration(
                color: containerclr,
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: OdDocText(
                  text: "1",
                  clrtxt: Color(0xffFFFFFF),
                  fontsize: 8,
                  fontweight: FontWeight.w500,
                ),
              ),
            ),
          ],
        )
      ],
    ),
  );
}
