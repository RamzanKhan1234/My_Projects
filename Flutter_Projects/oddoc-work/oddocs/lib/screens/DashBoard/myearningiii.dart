import 'package:flutter/material.dart';
import 'package:oddoc/custom_widgets/Constant/constant.dart';
import 'package:oddoc/custom_widgets/LoginContant/buttonlas.dart';
import 'package:oddoc/custom_widgets/container.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';

class MyEarningIII extends StatelessWidget {
  const MyEarningIII({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Constants().widthboxconstant(context, 0.01),
          // Container(
          //   height: MediaQuery.sizeOf(context).height * 0.08,
          //   width: MediaQuery.sizeOf(context).width * 0.08,
          //   decoration: BoxDecoration(
          //     shape: BoxShape.circle,
          //     border: Border.all(
          //       width: 1,
          //       color: Colors.white,
          //     ),
          //   ),
          //   child: const Center(
          //     child: Icon(
          //       Icons.arrow_back,
          //       color: Colors.white,
          //       size: 25,
          //     ),
          //   ),
          // ),
          const Spacer(),
          const OdDocText(
            text: "My Payments",
            fontweight: FontWeight.w500,
            fontsize: 16,
            clrtxt: Color(0xffFFFFFF),
          ),
          const Spacer(),
          Container(),
          Constants().widthboxconstant(context, 0.01)
        ],
        centerTitle: true,
        backgroundColor: const Color(0xff1E76F9),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            // mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // const CircileBtn(),
              // const LinearProgressIndicator(
              //   value: 0,
              // ),
              Padding(
                padding: const EdgeInsets.only(left: 15, right: 15),
                child: Column(
                  // mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Constants().heightboxconstant(context, 0.01),
                    const OdDocText(
                      text: "My Payments",
                      fontfamily: "Poppins",
                      fontsize: 22,
                      fontweight: FontWeight.w500,
                      clrtxt: Color(0xff333333),
                    ),
                    Constants().heightboxconstant(context, 0.007),
                    InkWell(
                      child: Card(
                        elevation: 1,
                        child: Container(
                          height: MediaQuery.sizeOf(context).height * 0.2,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            // color: Color(0xffEBF7FF),
                            // color: Colors.amber,
                            border: Border.all(
                              width: 1,
                              color: const Color(
                                0xff24B0FF,
                              ),
                            ),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(
                                top: 15, left: 10, right: 10, bottom: 15),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    OdDocText(
                                      text: "Golden Card Balance",
                                      fontfamily: "Poppins",
                                      fontsize: 10,
                                      fontweight: FontWeight.w500,
                                      clrtxt: Color(0xff808080),
                                    ),
                                    OdDocText(
                                      text: "56+23.67",
                                      fontfamily: "Poppins",
                                      fontsize: 10,
                                      fontweight: FontWeight.w500,
                                      clrtxt: Color(0xff808080),
                                    ),
                                  ],
                                ),
                                const OdDocText(
                                  text: "5623.67",
                                  fontfamily: "Poppins",
                                  fontsize: 24,
                                  fontweight: FontWeight.w500,
                                  clrtxt: Color(0xff4D4D4D),
                                ),
                                Container(),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    Constants().heightboxconstant(context, 0.02),
                    CustomContainer(
                      height: 0.2,
                      width: double.infinity,
                      boxclr: const Color(0xff242424),
                      borderRadius: BorderRadius.circular(5),
                      widget: Padding(
                        padding: const EdgeInsets.only(left: 30, right: 30),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Column(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    OdDocText(
                                      textAlign: TextAlign.left,
                                      text: "Balance               ",
                                      fontsize: 13,
                                      fontweight: FontWeight.w500,
                                      clrtxt: Color(0xff4A86BE),
                                    ),
                                    OdDocText(
                                      textAlign: TextAlign.left,
                                      text: "250CR             ",
                                      fontsize: 10,
                                      fontweight: FontWeight.w400,
                                      clrtxt: Color(0xff4A86BE),
                                    ),
                                  ],
                                ),
                                Image.asset(
                                  "Assets/images/dashboard/goldcard.png",
                                ),
                              ],
                            ),
                            SizedBox(
                              height: MediaQuery.sizeOf(context).height * 0.01,
                            ),
                            Container(
                              color: const Color(0xffD9D9D9),
                              height: 1,
                            ),
                            SizedBox(
                              height: MediaQuery.sizeOf(context).height * 0.01,
                            ),
                            const OdDocText(
                              text: "5230 1234 5678 9012",
                              fontsize: 16,
                              fontweight: FontWeight.w600,
                              clrtxt: Color(0xffFBA11B),
                            ),
                            SizedBox(
                              height: MediaQuery.sizeOf(context).height * 0.01,
                            ),
                            const Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                OdDocText(
                                  text: "Danish Gulsher",
                                  fontsize: 10,
                                  fontweight: FontWeight.w500,
                                  clrtxt: Color(0xffFFFFFF),
                                ),
                                OdDocText(
                                  text: "EXP\n8/04/24",
                                  fontsize: 8,
                                  fontweight: FontWeight.w400,
                                  clrtxt: Color(0xffAAAAAA),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                    Constants().heightboxconstant(context, 0.02),
                    const ButtonLAS(
                      text: "Withdrawal Payment ",
                    ),
                    Constants().heightboxconstant(context, 0.02),
                    const OdDocText(
                      text: "Today’s Team Count",
                      fontfamily: "Poppins",
                      fontsize: 20,
                      fontweight: FontWeight.w500,
                      clrtxt: Color(0xff403C3C),
                    ),
                    Constants().heightboxconstant(context, 0.02),
                    Container(
                      height: MediaQuery.sizeOf(context).height * 0.08,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          // color: Colors.amber,
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(
                              width: 1, color: const Color(0xffB3B3B3))),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(
                              left: 15,
                              right: 15,
                              top: 10,
                              bottom: 1,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                OdDocText(
                                  text: "Bank Transfer",
                                  fontfamily: "Poppins",
                                  fontsize: 10,
                                  fontweight: FontWeight.w400,
                                  clrtxt: Color(0xff343434),
                                ),
                                OdDocText(
                                  text: "+2500.95",
                                  fontfamily: "Poppins",
                                  fontsize: 10,
                                  fontweight: FontWeight.w400,
                                  clrtxt: Color(0xff51CD4F),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(
                              left: 15,
                              right: 15,
                              top: 5,
                              bottom: 10,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                OdDocText(
                                  text: "Salary of March",
                                  fontfamily: "Poppins",
                                  fontsize: 8,
                                  fontweight: FontWeight.w400,
                                  clrtxt: Color(0xff929292),
                                ),
                                OdDocText(
                                  text: "03/24/23",
                                  fontfamily: "Poppins",
                                  fontsize: 8,
                                  fontweight: FontWeight.w400,
                                  clrtxt: Color(0xff929292),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Constants().heightboxconstant(context, 0.02),
                    Container(
                      height: MediaQuery.sizeOf(context).height * 0.08,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        // color: Colors.amber,
                        borderRadius: BorderRadius.circular(5),
                        border: Border.all(
                          width: 1,
                          color: const Color(0xffB3B3B3),
                        ),
                      ),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(
                              left: 15,
                              right: 15,
                              top: 10,
                              bottom: 1,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                OdDocText(
                                  text: "Flat Rental",
                                  fontfamily: "Poppins",
                                  fontsize: 10,
                                  fontweight: FontWeight.w400,
                                  clrtxt: Color(0xff343434),
                                ),
                                OdDocText(
                                  text: "-445.00",
                                  fontfamily: "Poppins",
                                  fontsize: 10,
                                  fontweight: FontWeight.w400,
                                  clrtxt: Color(0xffFF6A61),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(
                              left: 15,
                              right: 15,
                              top: 5,
                              bottom: 10,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                OdDocText(
                                  text: "Apartment Rent",
                                  fontfamily: "Poppins",
                                  fontsize: 8,
                                  fontweight: FontWeight.w400,
                                  clrtxt: Color(0xff929292),
                                ),
                                OdDocText(
                                  text: "09/24/23",
                                  fontfamily: "Poppins",
                                  fontsize: 8,
                                  fontweight: FontWeight.w400,
                                  clrtxt: Color(0xff929292),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Constants().heightboxconstant(context, 0.02),
                    Container(
                      height: MediaQuery.sizeOf(context).height * 0.08,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          // color: Colors.amber,
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(
                              width: 1, color: const Color(0xffB3B3B3))),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(
                              left: 15,
                              right: 15,
                              top: 10,
                              bottom: 1,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                OdDocText(
                                  text: "Utility Bills",
                                  fontfamily: "Poppins",
                                  fontsize: 10,
                                  fontweight: FontWeight.w400,
                                  clrtxt: Color(0xff343434),
                                ),
                                OdDocText(
                                  text: "-45.00",
                                  fontfamily: "Poppins",
                                  fontsize: 10,
                                  fontweight: FontWeight.w400,
                                  clrtxt: Color(0xffFF6A61),
                                ),
                              ],
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(
                              left: 15,
                              right: 15,
                              top: 5,
                              bottom: 10,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                OdDocText(
                                  text: "Salary of March",
                                  fontfamily: "Poppins",
                                  fontsize: 8,
                                  fontweight: FontWeight.w400,
                                  clrtxt: Color(0xff929292),
                                ),
                                OdDocText(
                                  text: "03/24/23",
                                  fontfamily: "Poppins",
                                  fontsize: 8,
                                  fontweight: FontWeight.w400,
                                  clrtxt: Color(0xff929292),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Constants().heightboxconstant(context, 0.02),
                    Constants().heightboxconstant(context, 0.03),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
