import 'package:flutter/material.dart';
import 'package:oddoc/custom_widgets/Constant/constant.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';

class SocialI extends StatelessWidget {
  const SocialI({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xff1E76F9),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.05,
              ),
              // Container(
              //   width: MediaQuery.sizeOf(context).width * 0.08,
              //   decoration: BoxDecoration(
              //       shape: BoxShape.circle,
              //       border: Border.all(
              //         width: 1,
              //         color: const Color(0xffFFFFFF),
              //       )),
              //   child: const CircleAvatar(
              //     backgroundColor: Colors.transparent,
              //     child: Icon(
              //       Icons.arrow_back,
              //       color: Colors.white,
              //     ),
              //   ),
              // ),
              SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.76,
              ),
              Image.asset("Assets/images/Bell.png"),
              SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.05,
              ),
            ],
          )
        ],
      ),
      body: SafeArea(
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height,
          width: MediaQuery.sizeOf(context).width,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 15, right: 15),
                  child: Column(
                    // mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Constants().heightboxconstant(context, 0.02),
                      const OdDocText(
                        text: "Social Feed",
                        clrtxt: Color(0xff403C3C),
                        fontsize: 20,
                        fontweight: FontWeight.w500,
                      ),
                      Row(
                        children: [
                          Container(
                            width: MediaQuery.sizeOf(context).width * 0.15,
                            height: MediaQuery.sizeOf(context).height * 0.08,
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(
                                    "Assets/images/social/sociali.png"),
                              ),
                            ),
                          ),
                          Constants().widthboxconstant(context, 0.01),
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              OdDocText(
                                text: "Devon Lane",
                                clrtxt: Color(0xff333333),
                                fontsize: 16,
                                fontweight: FontWeight.w500,
                              ),
                              OdDocText(
                                text: "New York, America",
                                clrtxt: Color(0xff818181),
                                fontsize: 14,
                                fontweight: FontWeight.w400,
                              ),
                            ],
                          ),
                          const Spacer(),
                        ],
                      ),
                      Container(
                        height: MediaQuery.sizeOf(context).height * 0.27,
                        width: double.infinity,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage(
                                  "Assets/images/social/socialii.png"),
                              fit: BoxFit.fill),
                        ),
                      ),
                      Constants().heightboxconstant(context, 0.01),
                      Row(
                        children: [
                          Image.asset("Assets/images/social/socialiii.png"),
                          Constants().widthboxconstant(context, 0.01),
                          const OdDocText(
                            text: "Like",
                            clrtxt: Color(0xff343434),
                            fontsize: 14,
                            fontweight: FontWeight.w400,
                          ),
                          const Spacer(),
                          Image.asset("Assets/images/social/socialiv.png"),
                          Constants().widthboxconstant(context, 0.01),
                          const OdDocText(
                            text: "Comment",
                            clrtxt: Color(0xff343434),
                            fontsize: 14,
                            fontweight: FontWeight.w400,
                          ),
                          const Spacer(),
                          Image.asset("Assets/images/social/socialv.png"),
                          Constants().widthboxconstant(context, 0.01),
                          const OdDocText(
                            text: "Share",
                            clrtxt: Color(0xff343434),
                            fontsize: 14,
                            fontweight: FontWeight.w400,
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                Constants().heightboxconstant(context, 0.02),
                Container(
                  height: 1,
                  color: const Color(0xffE6E6E6),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 15, right: 15),
                  child: Column(
                    // mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Constants().heightboxconstant(context, 0.02),
                      Row(
                        children: [
                          Container(
                            width: MediaQuery.sizeOf(context).width * 0.15,
                            height: MediaQuery.sizeOf(context).height * 0.08,
                            decoration: const BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(
                                    "Assets/images/social/sociali.png"),
                              ),
                            ),
                          ),
                          Constants().widthboxconstant(context, 0.01),
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              OdDocText(
                                text: "Devon Lane",
                                clrtxt: Color(0xff333333),
                                fontsize: 16,
                                fontweight: FontWeight.w500,
                              ),
                              OdDocText(
                                text: "New York, America",
                                clrtxt: Color(0xff818181),
                                fontsize: 14,
                                fontweight: FontWeight.w400,
                              ),
                            ],
                          ),
                          const Spacer(),
                        ],
                      ),
                      Container(
                        height: MediaQuery.sizeOf(context).height * 0.27,
                        width: double.infinity,
                        decoration: const BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage(
                                  "Assets/images/social/socialii.png"),
                              fit: BoxFit.fill),
                        ),
                      ),
                      Constants().heightboxconstant(context, 0.01),
                      Row(
                        children: [
                          Image.asset("Assets/images/social/socialvi.png"),
                          Constants().widthboxconstant(context, 0.01),
                          const OdDocText(
                            text: "Like",
                            clrtxt: Color(0xff343434),
                            fontsize: 14,
                            fontweight: FontWeight.w400,
                          ),
                          const Spacer(),
                          Image.asset("Assets/images/social/socialiv.png"),
                          Constants().widthboxconstant(context, 0.01),
                          const OdDocText(
                            text: "Comment",
                            clrtxt: Color(0xff343434),
                            fontsize: 14,
                            fontweight: FontWeight.w400,
                          ),
                          const Spacer(),
                          Image.asset("Assets/images/social/socialv.png"),
                          Constants().widthboxconstant(context, 0.01),
                          const OdDocText(
                            text: "Share",
                            clrtxt: Color(0xff343434),
                            fontsize: 14,
                            fontweight: FontWeight.w400,
                          ),
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
