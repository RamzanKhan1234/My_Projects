import 'package:flutter/material.dart';
import 'package:oddoc/custom_widgets/Constant/constant.dart';
import 'package:oddoc/custom_widgets/LoginContant/buttonlas.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';

class MyEarnings extends StatelessWidget {
  const MyEarnings({super.key});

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
            text: "My Earnings",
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
                      text: "My Earnings",
                      fontfamily: "Poppins",
                      fontsize: 22,
                      fontweight: FontWeight.w500,
                      clrtxt: Color(0xff333333),
                    ),
                    Constants().heightboxconstant(context, 0.005),
                    Container(
                      height: 1,
                      color: const Color(0xffE6E6E6),
                    ),
                    Constants().heightboxconstant(context, 0.005),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Constants().heightboxconstant(context, 0.04),
                        const OdDocText(
                          text: "Your current plan:",
                          fontfamily: "Poppins",
                          fontsize: 14,
                          fontweight: FontWeight.w500,
                          clrtxt: Color(0xff24B0FF),
                        ),
                        Row(
                          children: [
                            Image.asset("Assets/images/myearning/earningi.png"),
                            Constants().widthboxconstant(context, 0.02),
                            const OdDocText(
                              text: "Golden member",
                              fontfamily: "Poppins",
                              fontsize: 14,
                              fontweight: FontWeight.w500,
                              clrtxt: Color(0xff343434),
                            ),
                          ],
                        ),
                        Constants().heightboxconstant(context, 0.04),
                      ],
                    ),
                    Constants().heightboxconstant(context, 0.005),
                    Container(
                      height: 1,
                      color: const Color(0xffE6E6E6),
                    ),
                    Constants().heightboxconstant(context, 0.01),
                    SizedBox(
                      width: double.infinity,
                      child: Image.asset(
                          "Assets/images/myearning/earnmoneyscr.png"),
                    ),
                    // Container(
                    //   height: MediaQuery.sizeOf(context).height * 0.3,
                    //   width: double.infinity,
                    //   decoration: BoxDecoration(
                    //     // color: Color(0xffEBF7FF),
                    //     color: Colors.amber,
                    //     borderRadius: BorderRadius.circular(5),
                    //   ),
                    //   child: Column(
                    //     children: [
                    //       Constants().heightboxconstant(context, 0.013),
                    //       Padding(
                    //         padding: const EdgeInsets.only(left: 15, right: 15),
                    //         child: Row(
                    //           crossAxisAlignment: CrossAxisAlignment.start,
                    //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //           children: [
                    //             OdDocText(
                    //               text: "Golden member",
                    //               fontfamily: "Poppins",
                    //               fontsize: 14,
                    //               fontweight: FontWeight.w500,
                    //               clrtxt: Color(0xff343434),
                    //             ),
                    //             Constants().widthboxconstant(context, 0.02),
                    //             Image.asset(
                    //                 "Assets/images/myearning/myearningii.png"),
                    //           ],
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    Constants().heightboxconstant(context, 0.02),
                    Container(
                      height: 1,
                      color: const Color(0xffE6E6E6),
                    ),
                    Constants().heightboxconstant(context, 0.02),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        OdDocText(
                          text: "My Team",
                          fontfamily: "Poppins",
                          fontsize: 14,
                          fontweight: FontWeight.w500,
                          clrtxt: Color(0xff4B4B4B),
                        ),
                        OdDocText(
                          text: "View detail",
                          fontfamily: "Poppins",
                          fontsize: 10,
                          fontweight: FontWeight.w400,
                          clrtxt: Color(0xff24B0FF),
                        ),
                      ],
                    ),
                    Constants().heightboxconstant(context, 0.02),
                    SizedBox(
                      width: double.infinity,
                      child: Image.asset(
                        "Assets/images/myearning/myearninggraphi.png",
                        fit: BoxFit.fill,
                      ),
                    ),
                    // Container(
                    //   height: MediaQuery.sizeOf(context).height * 0.3,
                    //   width: double.infinity,
                    //   decoration: BoxDecoration(
                    //     // color: Color(0xffEBF7FF),
                    //     color: Colors.amber,
                    //     borderRadius: BorderRadius.circular(5),
                    //   ),
                    //   child: Column(
                    //     children: [
                    //       Constants().heightboxconstant(context, 0.013),
                    //       Padding(
                    //         padding: const EdgeInsets.only(left: 15, right: 15),
                    //         child: Row(
                    //           crossAxisAlignment: CrossAxisAlignment.start,
                    //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //           children: [
                    //             OdDocText(
                    //               text: "Golden member",
                    //               fontfamily: "Poppins",
                    //               fontsize: 14,
                    //               fontweight: FontWeight.w500,
                    //               clrtxt: Color(0xff343434),
                    //             ),
                    //             Constants().widthboxconstant(context, 0.02),
                    //             Image.asset(
                    //                 "Assets/images/myearning/myearningii.png"),
                    //           ],
                    //         ),
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    Constants().heightboxconstant(context, 0.02),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          height: MediaQuery.sizeOf(context).height * 0.1,
                          width: MediaQuery.sizeOf(context).width * 0.43,
                          decoration: BoxDecoration(
                            color: const Color(0xffEBF7FF),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Column(
                            children: [
                              Constants().heightboxconstant(context, 0.01),
                              Padding(
                                padding: const EdgeInsets.only(
                                  left: 8,
                                  right: 8,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const OdDocText(
                                      text: "Today’s Team Count",
                                      fontfamily: "Poppins",
                                      fontsize: 9,
                                      fontweight: FontWeight.w400,
                                      clrtxt: Color(0xff343434),
                                    ),
                                    Image.asset(
                                        "Assets/images/myearning/myearningiv.png")
                                  ],
                                ),
                              ),
                              Constants().heightboxconstant(context, 0.019),
                              const OdDocText(
                                text: "02",
                                fontfamily: "Poppins",
                                fontsize: 14,
                                fontweight: FontWeight.w600,
                                clrtxt: Color(0xff000000),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          height: MediaQuery.sizeOf(context).height * 0.1,
                          width: MediaQuery.sizeOf(context).width * 0.43,
                          decoration: BoxDecoration(
                            // color: Colors.amber,
                            color: const Color(0xffEBF7FF),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Column(
                            children: [
                              Constants().heightboxconstant(context, 0.01),
                              Padding(
                                padding: const EdgeInsets.only(
                                  left: 8,
                                  right: 8,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const OdDocText(
                                      text: "Total Team Count",
                                      fontfamily: "Poppins",
                                      fontsize: 9,
                                      fontweight: FontWeight.w400,
                                      clrtxt: Color(0xff343434),
                                    ),
                                    Image.asset(
                                        "Assets/images/myearning/myearningv.png")
                                  ],
                                ),
                              ),
                              Constants().heightboxconstant(context, 0.019),
                              const OdDocText(
                                text: "04",
                                fontfamily: "Poppins",
                                fontsize: 14,
                                fontweight: FontWeight.w600,
                                clrtxt: Color(0xff000000),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Constants().heightboxconstant(context, 0.02),
                    const ButtonLAS(
                      text: "My Payments",
                    ),
                    Constants().heightboxconstant(context, 0.02),
                    Container(
                      height: 1,
                      color: const Color(0xffE6E6E6),
                    ),
                    Constants().heightboxconstant(context, 0.01),
                    const OdDocText(
                      text: "Share & Earn",
                      fontfamily: "Poppins",
                      fontsize: 14,
                      fontweight: FontWeight.w500,
                      clrtxt: Color(0xff4B4B4B),
                    ),
                    Constants().heightboxconstant(context, 0.02),
                    Container(
                      height: MediaQuery.sizeOf(context).height * 0.15,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        // color: Colors.amber,
                        color: const Color(0xffEBF7FF),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                  "Assets/images/myearning/myearningvi.png"),
                              Constants().widthboxconstant(context, 0.04),
                              Image.asset(
                                  "Assets/images/myearning/myearningvii.png"),
                              Constants().widthboxconstant(context, 0.04),
                              Image.asset(
                                  "Assets/images/myearning/myearningviii.png"),
                              Constants().widthboxconstant(context, 0.04),
                              Image.asset(
                                  "Assets/images/myearning/myearningxi.png"),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const OdDocText(
                                text: "Share your referral link",
                                fontfamily: "Poppins",
                                fontsize: 12,
                                fontweight: FontWeight.w500,
                                clrtxt: Color(0xff46ADF9),
                              ),
                              Constants().widthboxconstant(context, 0.02),
                              Image.asset(
                                  "Assets/images/myearning/myearningx.png"),
                            ],
                          ),
                        ],
                      ),
                    ),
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
