import 'package:flutter/material.dart';
import 'package:oddoc/custom_widgets/Constant/constant.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';

class AppSettings extends StatelessWidget {
  const AppSettings({super.key});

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
              // Container(
              //   height: 36,
              //   width: 36,
              //   decoration: BoxDecoration(
              //     borderRadius: BorderRadius.circular(
              //       350,
              //     ),
              //     border: Border.all(
              //       width: 2,
              //       color: const Color(0xffFFFFFF),
              //     ),
              //   ),
              //   child: const Center(
              //     child: Icon(
              //       Icons.arrow_back,
              //       color: Color(0xffFFFFFF),
              //     ),
              //   ),
              // ),
              // Spacer(),
              SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.4,
              ),
              const OdDocText(
                text: "Esther Howard",
                clrtxt: Color(0xffFFFFFF),
                fontsize: 14,
                fontweight: FontWeight.w400,
              ),
              SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.03,
              ),
              Container(
                width: MediaQuery.sizeOf(context).width * 0.09,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      width: 1,
                      color: const Color(0xffFFFFFF),
                    ),
                    image: const DecorationImage(
                      image: AssetImage("Assets/images/chats/chatsi.png"),
                    )),
              ),
              // Image.asset("Assets/images/xcircle.png"),
              SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.05,
              ),
            ],
          )
        ],
      ),
      body: SingleChildScrollView(
        child: SizedBox(
          width: MediaQuery.sizeOf(context).width,
          height: MediaQuery.sizeOf(context).height,
          child: Padding(
            padding: const EdgeInsets.only(left: 15, right: 15),
            child: Column(
              // mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Constants().heightboxconstant(context, 0.02),
                const OdDocText(
                  text: "Monday, Nov 13 at 10:40am",
                  clrtxt: Color(0xffB3B3B3),
                  fontsize: 14,
                  fontweight: FontWeight.w400,
                ),
                Constants().heightboxconstant(context, 0.09),
                Align(
                  alignment: Alignment.topLeft,
                  child: Card(
                    elevation: 2,
                    child: SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.08,
                      width: MediaQuery.sizeOf(context).width * 0.5,
                      child: const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Center(
                          child: OdDocText(
                            text: "Hey! Adnan? Are you at offcie? or not?",
                            clrtxt: Color(0xff727272),
                            fontsize: 10,
                            fontweight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.topRight,
                  child: Card(
                    elevation: 2,
                    child: Container(
                      height: MediaQuery.sizeOf(context).height * 0.04,
                      width: MediaQuery.sizeOf(context).width * 0.2,
                      decoration: BoxDecoration(
                          color: const Color(0xff24B0FF),
                          borderRadius: BorderRadius.circular(5)),
                      child: const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Center(
                          child: OdDocText(
                            text: "Yes Sir!",
                            clrtxt: Color(0xffFFFFFF),
                            fontsize: 10,
                            fontweight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.topRight,
                  child: Card(
                    elevation: 2,
                    child: Container(
                      height: MediaQuery.sizeOf(context).height * 0.04,
                      width: MediaQuery.sizeOf(context).width * 0.2,
                      decoration: BoxDecoration(
                          color: const Color(0xff24B0FF),
                          borderRadius: BorderRadius.circular(5)),
                      child: const Padding(
                        padding: EdgeInsets.all(2.0),
                        child: Center(
                          child: OdDocText(
                            text: "I’m at office",
                            clrtxt: Color(0xffFFFFFF),
                            fontsize: 10,
                            fontweight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.topLeft,
                  child: Card(
                    elevation: 2,
                    child: SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.08,
                      width: MediaQuery.sizeOf(context).width * 0.7,
                      child: const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Center(
                          child: OdDocText(
                            text:
                                "Ok if in case you meet Sir Paras So, what do you want to say? Give me a call.",
                            clrtxt: Color(0xff727272),
                            fontsize: 10,
                            fontweight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.topRight,
                  child: Card(
                    elevation: 2,
                    child: Container(
                      height: MediaQuery.sizeOf(context).height * 0.04,
                      width: MediaQuery.sizeOf(context).width * 0.4,
                      decoration: BoxDecoration(
                          color: const Color(0xff24B0FF),
                          borderRadius: BorderRadius.circular(5)),
                      child: const Padding(
                        padding: EdgeInsets.all(2.0),
                        child: Center(
                          child: OdDocText(
                            text: "Okay sir, I will tell them",
                            clrtxt: Color(0xffFFFFFF),
                            fontsize: 10,
                            fontweight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.topLeft,
                  child: Card(
                    elevation: 2,
                    child: SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.04,
                      width: MediaQuery.sizeOf(context).width * 0.3,
                      child: const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Center(
                          child: OdDocText(
                            text: "Ok Thanks!",
                            clrtxt: Color(0xff727272),
                            fontsize: 10,
                            fontweight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.topRight,
                  child: Card(
                    elevation: 2,
                    child: Container(
                      height: MediaQuery.sizeOf(context).height * 0.04,
                      width: MediaQuery.sizeOf(context).width * 0.4,
                      decoration: BoxDecoration(
                          color: const Color(0xff24B0FF),
                          borderRadius: BorderRadius.circular(5)),
                      child: const Padding(
                        padding: EdgeInsets.all(2.0),
                        child: Center(
                          child: OdDocText(
                            text: "Your Welcome Sir!",
                            clrtxt: Color(0xffFFFFFF),
                            fontsize: 10,
                            fontweight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: MediaQuery.sizeOf(context).height * 0.08,
                      width: MediaQuery.sizeOf(context).width * 0.08,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xffEBEBEB),
                      ),
                      child: const Icon(
                        Icons.add,
                      ),
                    ),
                    Container(
                      width: MediaQuery.sizeOf(context).width * 0.8,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          color: const Color(0xffEBF7FF),
                          border: Border.all(
                              width: 1, color: const Color(0xffE6E6E6))),
                      child: TextFormField(
                        style: const TextStyle(
                          color: Colors.black,
                        ),
                        decoration: InputDecoration(
                          contentPadding:
                              const EdgeInsets.only(left: 12, top: 10),
                          hintText: "Search messages",
                          border: InputBorder.none,
                          suffixIcon: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              height: MediaQuery.sizeOf(context).height * 0.01,
                              width: MediaQuery.sizeOf(context).width * 0.01,
                              decoration: const BoxDecoration(
                                  color: Color(0xff2F97F6),
                                  shape: BoxShape.circle),
                              child: const Icon(
                                Icons.arrow_upward,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                // Container(
                //   child: Row(
                //     children: [
                //       Container(
                //         width: MediaQuery.sizeOf(context).width * 0.15,
                //         height: MediaQuery.sizeOf(context).height * 0.15,
                //         decoration: BoxDecoration(
                //           image: DecorationImage(
                //             image: AssetImage("Assets/images/chats/chatsi.png"),
                //           ),
                //         ),
                //       ),
                //       Constants().widthboxconstant(context, 0.01),
                //       Column(
                //         crossAxisAlignment: CrossAxisAlignment.start,
                //         children: [
                //           OdDocText(
                //             text: "Wade Warren",
                //             clrtxt: Color(0xff403C3C),
                //             fontsize: 16,
                //             fontweight: FontWeight.w500,
                //           ),
                //           OdDocText(
                //             text: "Adnan? Are you at Hospital?",
                //             clrtxt: Color(0xff24B0FF),
                //             fontsize: 12,
                //             fontweight: FontWeight.w400,
                //           ),
                //         ],
                //       ),
                //       Spacer(),
                //       Column(
                //         crossAxisAlignment: CrossAxisAlignment.end,
                //         children: [
                //           OdDocText(
                //             text: "Today",
                //             clrtxt: Color(0xff24B0FF),
                //             fontsize: 12,
                //             fontweight: FontWeight.w400,
                //           ),
                //           Container(
                //             height: MediaQuery.sizeOf(context).height * 0.04,
                //             width: MediaQuery.sizeOf(context).width * 0.04,
                //             decoration: BoxDecoration(
                //               color: Color(0xff24B0FF),
                //               shape: BoxShape.circle,
                //             ),
                //             child: Center(
                //               child: OdDocText(
                //                 text: "1",
                //                 clrtxt: Color(0xffFFFFFF),
                //                 fontsize: 8,
                //                 fontweight: FontWeight.w500,
                //               ),
                //             ),
                //           ),
                //         ],
                //       )
                //     ],
                //   ),
                // ),
                Constants().heightboxconstant(context, 0.03)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
