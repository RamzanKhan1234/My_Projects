import 'package:flutter/material.dart';
import 'package:oddoc/custom_widgets/Constant/constant.dart';
import 'package:oddoc/custom_widgets/container.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';
import 'package:oddoc/screens/HomeScreen/homescreeniv.dart';

class HomeScreen3 extends StatefulWidget {
  const HomeScreen3({
    super.key,
    // this.profiles
  });
  // final Profiles? profiles;

  @override
  State<HomeScreen3> createState() => _HomeScreen3State();
}

class _HomeScreen3State extends State<HomeScreen3> {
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
              // InkWell(
              //   onTap: () {
              //     Navigator.pop(context);
              //   },
              //   child: Container(
              //     height: 36,
              //     width: 36,
              //     decoration: BoxDecoration(
              //       borderRadius: BorderRadius.circular(
              //         350,
              //       ),
              //       border: Border.all(
              //         width: 2,
              //         color: const Color(0xffFFFFFF),
              //       ),
              //     ),
              //     child: const Center(
              //       child: Icon(
              //         Icons.arrow_back,
              //         color: Color(0xffFFFFFF),
              //       ),
              //     ),
              //   ),
              // ),
              SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.71,
              ),
              Image.asset("Assets/images/xcircle.png"),
              SizedBox(
                width: MediaQuery.sizeOf(context).width * 0.05,
              ),
            ],
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.02,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: CustomContainer(
                width: double.infinity,
                height: 0.55,
                boxclr: const Color(0xffEBF7FF),
                borderRadius: BorderRadius.circular(5),
                widget: Padding(
                  padding: const EdgeInsets.only(left: 15, right: 15, top: 10),
                  child: Column(
                    children: [
                      SizedBox(
                        height: MediaQuery.sizeOf(context).height * 0.03,
                      ),
                      Container(
                          height: 200,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                          ),
                          width: double.infinity,
                          child: Image.asset("Assets/images/rectanglehome.png")
                          // Image.network(
                          //   // "http://odservices.oddial.com/${widget.profiles!.image}",
                          //   fit: BoxFit.fill,
                          // ),
                          ),
                      Row(
                        children: [
                          const OdDocText(
                            text: "Dr Alexander",
                            // "Dr. ${widget.profiles!.firstName}  ${widget.profiles!.firstName}",
                            clrtxt: Color(0xff333333),
                            fontsize: 15,
                            fontweight: FontWeight.w500,
                          ),
                          const Spacer(),
                          Row(
                            children: [
                              SizedBox(
                                width: MediaQuery.sizeOf(context).width * 0.03,
                              ),
                              Image.asset(
                                "Assets/images/dashboard/stardash.png",
                              ),
                              SizedBox(
                                width: MediaQuery.sizeOf(context).width * 0.01,
                              ),
                              const OdDocText(
                                text: "4.5 (122 reviews)",
                                clrtxt: Color(0xff323232),
                                fontsize: 14,
                                fontweight: FontWeight.w400,
                              ),
                            ],
                          ),
                        ],
                      ),
                      Constants().heightboxconstant(context, 0.006),
                      const Align(
                        alignment: Alignment.topLeft,
                        child: OdDocText(
                          text: "",
                          // "${widget.profiles!.title} | ${widget.profiles!.specialization}  \n| ${widget.profiles!.education}",
                          clrtxt: Color(0xff676767),
                          fontsize: 10,
                          fontweight: FontWeight.w500,
                        ),
                      ),
                      Constants().heightboxconstant(context, 0.02),
                      const Row(
                        children: [
                          OdDocText(
                            text: "About",
                            clrtxt: Color(0xff333333),
                            fontsize: 14,
                            fontweight: FontWeight.w400,
                          ),
                        ],
                      ),
                      SizedBox(
                        height: MediaQuery.sizeOf(context).height * 0.004,
                      ),
                      const Row(
                        children: [
                          OdDocText(
                            text: "",
                            // "Dr. ${widget.profiles!.firstName} ${widget.profiles!.lastName} is an outstanding healthcare\nprofessional. Their expertise, empathetic approach, and\ngenuine concern for patients make them an exceptional\nchoice for anyone seeking top-notch medical care.",
                            clrtxt: Color(0xff333333),
                            fontsize: 9,
                            fontweight: FontWeight.w400,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Constants().heightboxconstant(context, 0.01),
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: Column(
                children: [
                  const Align(
                    alignment: Alignment.bottomLeft,
                    child: OdDocText(
                      text: "Availability",
                      clrtxt: Color(0xff333333),
                      fontsize: 14,
                      fontweight: FontWeight.w400,
                    ),
                  ),
                  Row(
                    children: [
                      CustomContainer(
                        height: 0.04,
                        width: 0.5,
                        boxclr: const Color(0xff46ADF9),
                        borderRadius: BorderRadius.circular(5),
                        widget: Row(
                          children: [
                            SizedBox(
                              width: MediaQuery.sizeOf(context).width * 0.03,
                            ),
                            Image.asset(
                              "Assets/images/calanderhome.png",
                            ),
                            SizedBox(
                              width: MediaQuery.sizeOf(context).width * 0.02,
                            ),
                            const OdDocText(
                              text: "Monday, July 11",
                              clrtxt: Color(0xffFFFFFF),
                              fontsize: 12,
                              fontweight: FontWeight.w400,
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      // SizedBox(
                      //   width: MediaQuery.sizeOf(context).width * 0.05,
                      // ),
                      CustomContainer(
                        height: 0.04,
                        width: 0.37,
                        boxclr: const Color(0xff46ADF9),
                        borderRadius: BorderRadius.circular(5),
                        widget: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              "Assets/images/calanderhome.png",
                            ),
                            SizedBox(
                              width: MediaQuery.sizeOf(context).width * 0.02,
                            ),
                            const OdDocText(
                              text: "6pm to 10pm",
                              clrtxt: Color(0xffFFFFFF),
                              fontsize: 12,
                              fontweight: FontWeight.w400,
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.015,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: Column(
                children: [
                  // Row(
                  //   children: [
                  //     CustomContainer(
                  //       height: 0.04,
                  //       width: 0.5,
                  //       boxclr: const Color(0xff46ADF9),
                  //       borderRadius: BorderRadius.circular(5),
                  //       widget: const Row(
                  //         mainAxisAlignment: MainAxisAlignment.center,
                  //         children: [
                  //           OdDocText(
                  //             text: "09   10   11   12   13   14   15   16",
                  //             clrtxt: Color(0xffFFFFFF),
                  //             fontsize: 12,
                  //             fontweight: FontWeight.w400,
                  //           ),
                  //         ],
                  //       ),
                  //     ),
                  //     const Spacer(),
                  //     // SizedBox(
                  //     //   width: MediaQuery.sizeOf(context).width * 0.05,
                  //     // ),
                  //     CustomContainer(
                  //       height: 0.04,
                  //       width: 0.37,
                  //       boxclr: const Color(0xff46ADF9),
                  //       borderRadius: BorderRadius.circular(5),
                  //       widget: Row(
                  //         mainAxisAlignment: MainAxisAlignment.end,
                  //         children: [
                  //           const OdDocText(
                  //             text: "2:30pm",
                  //             clrtxt: Color(0xffFFFFFF),
                  //             fontsize: 12,
                  //             fontweight: FontWeight.w400,
                  //           ),
                  //           SizedBox(
                  //             width: MediaQuery.sizeOf(context).width * 0.07,
                  //           ),
                  //           Image.asset(
                  //             "Assets/images/timebtnhome.png",
                  //           ),
                  //           SizedBox(
                  //             width: MediaQuery.sizeOf(context).width * 0.04,
                  //           ),
                  //         ],
                  //       ),
                  //     )
                  //   ],
                  // ),
                  SizedBox(
                    height: MediaQuery.sizeOf(context).height * 0.025,
                  ),
                  CustomContainer(
                    height: 0.05,
                    width: double.infinity,
                    boxclr: const Color(0xffEEA10D),
                    borderRadius: BorderRadius.circular(5),
                    widget: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          "Assets/images/calanderhome.png",
                        ),
                        SizedBox(
                          width: MediaQuery.sizeOf(context).width * 0.02,
                        ),
                        InkWell(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const HomeScreenii(
                                        // profiles: widget.profiles,
                                        )));
                          },
                          child: const OdDocText(
                            text: "Book appointment (1500 CR)",
                            clrtxt: Color(0xffFFFFFF),
                            fontsize: 12,
                            fontweight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: MediaQuery.sizeOf(context).height * 0.01,
                  ),
                  // CustomContainer(
                  //   height: 0.05,
                  //   width: double.infinity,
                  //   boxclr: const Color(0xff45B52A),
                  //   borderRadius: BorderRadius.circular(5),
                  //   widget: Row(
                  //     mainAxisAlignment: MainAxisAlignment.center,
                  //     children: [
                  //       Image.asset(
                  //         "Assets/images/videocameraiconhome.png",
                  //       ),
                  //       SizedBox(
                  //         width: MediaQuery.sizeOf(context).width * 0.02,
                  //       ),
                  //       const OdDocText(
                  //         text: "Book video consultation (1000 CR)",
                  //         clrtxt: Color(0xffFFFFFF),
                  //         fontsize: 12,
                  //         fontweight: FontWeight.w400,
                  //       ),
                  //     ],
                  //   ),
                  // ),
                ],
              ),
            ),
            SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.02,
            ),
            Container(
              height: 1,
              color: const Color(0xffF1F1F1),
            ),
            SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.02,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: CustomContainer(
                height: 0.13,
                width: double.infinity,
                widget: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(
                          children: [
                            Image.asset(
                              "Assets/images/Patienthome1.png",
                            ),
                            // OdDocText(
                            //   text: "${widget.profiles!.satisfiedPatients}",
                            //   clrtxt: const Color(0xff333333),
                            //   fontsize: 12,
                            //   fontweight: FontWeight.w500,
                            // ),
                            const OdDocText(
                              text: "Patients",
                              clrtxt: Color(0xff7F7F7F),
                              fontsize: 12,
                              fontweight: FontWeight.w400,
                            ),
                          ],
                        ),
                        // Column(
                        //   children: [
                        //     Image.asset(
                        //       "Assets/images/patienthome.png",
                        //     ),
                        //     OdDocText(
                        //       text: "${widget.profiles!.experienceYears}",
                        //       clrtxt: const Color(0xff333333),
                        //       fontsize: 12,
                        //       fontweight: FontWeight.w500,
                        //     ),
                        //     const OdDocText(
                        //       text: "Years expert",
                        //       clrtxt: Color(0xff7F7F7F),
                        //       fontsize: 12,
                        //       fontweight: FontWeight.w400,
                        //     ),
                        //   ],
                        // ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          // crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(
                              "Assets/images/Patient icon.png",
                            ),
                            const OdDocText(
                              text: "4.5+",
                              clrtxt: Color(0xff333333),
                              fontsize: 12,
                              fontweight: FontWeight.w500,
                            ),
                            const OdDocText(
                              text: "Rating",
                              clrtxt: Color(0xff7F7F7F),
                              fontsize: 12,
                              fontweight: FontWeight.w400,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.02,
            ),
            Container(
              height: 1,
              color: const Color(0xffF1F1F1),
            ),
            SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.02,
            ),
            const Padding(
              padding: EdgeInsets.only(left: 15, right: 15),
              child: Align(
                alignment: Alignment.topLeft,
                child: OdDocText(
                  textAlign: TextAlign.left,
                  text: "Reviews about Dr. Leslie Alexander",
                  clrtxt: Color(0xff7F7F7F),
                  fontsize: 14,
                  fontweight: FontWeight.w400,
                ),
              ),
            ),
            SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.02,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: CustomContainer(
                height: 0.1,
                width: double.infinity,
                border: Border.all(width: 1, color: const Color(0xff478AD9)),
                borderRadius: BorderRadius.circular(5),
                widget: Column(
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(
                            left: 12, right: 12, top: 10, bottom: 10),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Image.asset("Assets/images/thumbhome.png"),
                                const OdDocText(
                                  textAlign: TextAlign.left,
                                  text: "Satisfied",
                                  clrtxt: Color(0xff333333),
                                  fontsize: 10,
                                  fontweight: FontWeight.w400,
                                ),
                              ],
                            ),
                            const Align(
                              alignment: Alignment.topLeft,
                              child: OdDocText(
                                textAlign: TextAlign.left,
                                text:
                                    '"Excellent. She is very humble and listens very carefully"',
                                clrtxt: Color(0xff333333),
                                fontsize: 10,
                                fontweight: FontWeight.w400,
                              ),
                            ),
                            const Align(
                              alignment: Alignment.topLeft,
                              child: OdDocText(
                                textAlign: TextAlign.left,
                                text: "Verified Patient 2 months ago",
                                clrtxt: Color(0xff676767),
                                fontsize: 10,
                                fontweight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.02,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: CustomContainer(
                height: 0.1,
                width: double.infinity,
                border: Border.all(width: 1, color: const Color(0xff478AD9)),
                borderRadius: BorderRadius.circular(5),
                widget: Column(
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(
                            left: 12, right: 12, top: 10, bottom: 10),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Image.asset("Assets/images/thumbhome.png"),
                                const OdDocText(
                                  textAlign: TextAlign.left,
                                  text: "Satisfied",
                                  clrtxt: Color(0xff333333),
                                  fontsize: 10,
                                  fontweight: FontWeight.w400,
                                ),
                              ],
                            ),
                            const Align(
                              alignment: Alignment.topLeft,
                              child: OdDocText(
                                textAlign: TextAlign.left,
                                text:
                                    '"Excellent. She is very humble and listens very carefully"',
                                clrtxt: Color(0xff333333),
                                fontsize: 10,
                                fontweight: FontWeight.w400,
                              ),
                            ),
                            const Align(
                              alignment: Alignment.topLeft,
                              child: OdDocText(
                                textAlign: TextAlign.left,
                                text: "Verified Patient 2 months ago",
                                clrtxt: Color(0xff676767),
                                fontsize: 10,
                                fontweight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.02,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: CustomContainer(
                height: 0.1,
                width: double.infinity,
                border: Border.all(width: 1, color: const Color(0xff478AD9)),
                borderRadius: BorderRadius.circular(5),
                widget: Column(
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(
                            left: 12, right: 12, top: 10, bottom: 10),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Image.asset("Assets/images/thumbhome.png"),
                                const OdDocText(
                                  textAlign: TextAlign.left,
                                  text: "Satisfied",
                                  clrtxt: Color(0xff333333),
                                  fontsize: 10,
                                  fontweight: FontWeight.w400,
                                ),
                              ],
                            ),
                            const Align(
                              alignment: Alignment.topLeft,
                              child: OdDocText(
                                textAlign: TextAlign.left,
                                text:
                                    '"Excellent. She is very humble and listens very carefully"',
                                clrtxt: Color(0xff333333),
                                fontsize: 10,
                                fontweight: FontWeight.w400,
                              ),
                            ),
                            const Align(
                              alignment: Alignment.topLeft,
                              child: OdDocText(
                                textAlign: TextAlign.left,
                                text: "Verified Patient 2 months ago",
                                clrtxt: Color(0xff676767),
                                fontsize: 10,
                                fontweight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.02,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: CustomContainer(
                height: 0.04,
                width: double.infinity,
                borderRadius: BorderRadius.circular(5),
                border: Border.all(width: 1, color: const Color(0xff478AD9)),
                widget: const Center(
                  child: OdDocText(
                    textAlign: TextAlign.left,
                    text: "Load More",
                    fontsize: 13,
                    fontweight: FontWeight.w400,
                    clrtxt: Color(0xff478AD9),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.02,
            ),
            const Padding(
              padding: EdgeInsets.only(left: 15, right: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  OdDocText(
                    textAlign: TextAlign.left,
                    text: "Similar Doctors",
                    fontsize: 14,
                    fontweight: FontWeight.w400,
                    clrtxt: Color(0xff333333),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.02,
            ),
            CustomContainer(
              boxclr: Colors.white,
              height: 0.15,
              width: double.infinity,
              borderRadius: BorderRadius.circular(5),
              widget: Padding(
                padding: const EdgeInsets.only(
                  left: 30,
                ),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      SizedBox(
                        height: MediaQuery.sizeOf(context).height * 0.02,
                      ),
                      Row(
                        children: [
                          CustomContainer(
                            width: 0.6,
                            height: 0.1,
                            boxclr: const Color(0xffEBF7FF),
                            borderRadius: BorderRadius.circular(5),
                            widget: Column(
                              children: [
                                SizedBox(
                                  height:
                                      MediaQuery.sizeOf(context).height * 0.02,
                                ),
                                Row(
                                  children: [
                                    SizedBox(
                                      width: MediaQuery.sizeOf(context).width *
                                          0.02,
                                    ),
                                    Image.asset(
                                      "Assets/images/dashboard/ellipsedash1.png",
                                    ),
                                    Row(
                                      children: [
                                        SizedBox(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  0.02,
                                          height: MediaQuery.sizeOf(context)
                                                  .height *
                                              0.02,
                                        ),
                                        Column(
                                          children: [
                                            SizedBox(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  0.02,
                                            ),
                                            const OdDocText(
                                              textAlign: TextAlign.left,
                                              text: "Dr. Wade Warren",
                                              fontsize: 12,
                                              fontweight: FontWeight.w500,
                                              clrtxt: Color(0xff333333),
                                            ),
                                            Row(
                                              children: [
                                                Image.asset(
                                                    "Assets/images/dashboard/stardash.png"),
                                                const OdDocText(
                                                  textAlign: TextAlign.left,
                                                  text: "4.4 (101) reviews",
                                                  fontsize: 12,
                                                  fontweight: FontWeight.w400,
                                                  clrtxt: Color(0xff4A86BE),
                                                ),
                                              ],
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            width: MediaQuery.sizeOf(context).width * 0.04,
                          ),
                          CustomContainer(
                            width: 0.6,
                            height: 0.1,
                            boxclr: const Color(0xffEBF7FF),
                            borderRadius: BorderRadius.circular(5),
                            widget: Column(
                              children: [
                                SizedBox(
                                  height:
                                      MediaQuery.sizeOf(context).height * 0.02,
                                ),
                                Row(
                                  children: [
                                    SizedBox(
                                      width: MediaQuery.sizeOf(context).width *
                                          0.02,
                                    ),
                                    Image.asset(
                                      "Assets/images/dashboard/ellipsedash1.png",
                                    ),
                                    Row(
                                      children: [
                                        SizedBox(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  0.02,
                                          height: MediaQuery.sizeOf(context)
                                                  .height *
                                              0.02,
                                        ),
                                        Column(
                                          children: [
                                            SizedBox(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  0.02,
                                            ),
                                            const OdDocText(
                                              textAlign: TextAlign.left,
                                              text: "Dr. Wade Warren",
                                              fontsize: 12,
                                              fontweight: FontWeight.w500,
                                              clrtxt: Color(0xff333333),
                                            ),
                                            Row(
                                              children: [
                                                Image.asset(
                                                  "Assets/images/dashboard/stardash.png",
                                                ),
                                                const OdDocText(
                                                  textAlign: TextAlign.left,
                                                  text: "4.4 (101) reviews",
                                                  fontsize: 12,
                                                  fontweight: FontWeight.w400,
                                                  clrtxt: Color(0xff4A86BE),
                                                ),
                                              ],
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(
                        width: MediaQuery.sizeOf(context).width * 0.04,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              height: MediaQuery.sizeOf(context).height * 0.09,
            ),
          ],
        ),
      ),
    );
  }
}
