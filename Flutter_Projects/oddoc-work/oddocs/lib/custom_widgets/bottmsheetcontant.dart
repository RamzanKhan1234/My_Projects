// ignore_for_file: avoid_unnecessary_containers

import 'package:flutter/material.dart';
import 'package:oddoc/custom_widgets/ProFileContant/probutton.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';

void customBottomSheet(BuildContext context) {
  showModalBottomSheet(
      context: context,
      builder: (BuildContext mcontext) {
        return Container(
          height: MediaQuery.sizeOf(context).height * 0.5,
          width: double.infinity,
          decoration: const BoxDecoration(
            color: Color(0xffFFFFFF),
            borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16.0),
                topRight: Radius.circular(16.0)),
          ),
          child: Padding(
            padding: const EdgeInsets.only(top: 25, left: 20, right: 20),
            child: Column(
              children: [
                Row(
                  children: [
                    const OdDocText(
                      text: "Choose payment method",
                      fontsize: 14,
                      fontfamily: "Poppins",
                      fontweight: FontWeight.w500,
                      clrtxt: Color(0xff333333),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Image.asset(
                        "Assets/images/bottomsheet/bottomsheetcros.png",
                      ),
                    ),
                    SizedBox(
                      width: MediaQuery.sizeOf(context).width * 0.025,
                    ),
                  ],
                ),
                SizedBox(height: MediaQuery.sizeOf(context).height * 0.02),
                Container(
                  decoration: const BoxDecoration(
                    color: Color(0xffEBF7FF),
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        width: MediaQuery.sizeOf(context).width * 0.04,
                      ),
                      Image.asset(
                          "Assets/images/bottomsheet/bottomsheetpaypal.png"),
                      const Spacer(),
                      const OdDocText(
                        text: "Danish Gulsher\nWallet: 100",
                        fontsize: 13,
                        fontfamily: "Poppins",
                        fontweight: FontWeight.w400,
                        clrtxt: Color(0xff333333),
                      ),
                      const Spacer(),
                      Image.asset(
                          "Assets/images/bottomsheet/bottomsheettoptick.png"),
                      SizedBox(
                        width: MediaQuery.sizeOf(context).width * 0.04,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: MediaQuery.sizeOf(context).height * 0.02),
                Row(
                  children: [
                    SizedBox(
                      width: MediaQuery.sizeOf(context).width * 0.04,
                    ),
                    Image.asset(
                        "Assets/images/bottomsheet/bottomsheetvisa.png"),
                    SizedBox(
                      width: MediaQuery.sizeOf(context).width * 0.024,
                    ),
                    const OdDocText(
                      text: "Adnan Sarwar \n@Adnan.dogar",
                      fontsize: 13,
                      fontfamily: "Poppins",
                      fontweight: FontWeight.w400,
                      clrtxt: Color(0xff333333),
                    ),
                    const Spacer(),
                    Container(
                      width: MediaQuery.sizeOf(context).width * 0.35,
                      height: MediaQuery.sizeOf(context).height * 0.06,
                      color: const Color(0xffD9D9D9),
                    )
                  ],
                ),
                SizedBox(height: MediaQuery.sizeOf(context).height * 0.02),
                const Row(
                  children: [
                    OdDocText(
                      text: "send request for payment",
                      fontsize: 12,
                      fontfamily: "Poppins",
                      fontweight: FontWeight.w500,
                      clrtxt: Color(0xff000000),
                    ),
                    Spacer(),
                    OdDocText(
                      text: "Verify",
                      fontsize: 12,
                      fontfamily: "Poppins",
                      fontweight: FontWeight.w500,
                      clrtxt: Color(0xff000000),
                    ),
                  ],
                ),
                SizedBox(height: MediaQuery.sizeOf(context).height * 0.001),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(),
                    const Spacer(),
                    const OdDocText(
                      text: "Verified, we will use 50\n from sponser account",
                      fontsize: 12,
                      fontfamily: "Poppins",
                      fontweight: FontWeight.w500,
                      clrtxt: Color(0xff000000),
                    ),
                  ],
                ),
                SizedBox(height: MediaQuery.sizeOf(context).height * 0.02),
                Container(
                  height: MediaQuery.sizeOf(context).height * 0.05,
                  width: MediaQuery.sizeOf(context).width * 0.85,
                  decoration: BoxDecoration(
                      color: const Color(0xff5CFF41),
                      borderRadius: BorderRadius.circular(5)),
                  child: Row(
                    children: [
                      SizedBox(width: MediaQuery.sizeOf(context).width * 0.03),
                      Container(
                        child: Image.asset(
                            "Assets/images/bottomsheet/bottomsheetvctor.png"),
                      ),
                      SizedBox(width: MediaQuery.sizeOf(context).width * 0.01),
                      SizedBox(width: MediaQuery.sizeOf(context).width * 0.01),
                      const Column(
                        children: [
                          Spacer(),
                          OdDocText(
                            textAlign: TextAlign.left,
                            text: "We adhere totally on the data       ",
                            fontsize: 11,
                            fontfamily: "Poppins",
                            fontweight: FontWeight.w400,
                            clrtxt: Color(0xff4C4C4C),
                          ),
                          OdDocText(
                            textAlign: TextAlign.left,
                            text: "security standards of the industry.",
                            fontsize: 11,
                            fontfamily: "Poppins",
                            fontweight: FontWeight.w400,
                            clrtxt: Color(0xff4C4C4C),
                          ),
                          Spacer(),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: MediaQuery.sizeOf(context).height * 0.02),
                const ProButton(
                  text: "Continue",
                  clr: Color(0xff24B0FF),
                  clrtext: Color(0xffFFFFFF),
                )
              ],
            ),
          ),
        );
      });
}
