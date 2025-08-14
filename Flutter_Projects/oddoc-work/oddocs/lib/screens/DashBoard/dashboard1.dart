// ignore_for_file: avoid_unnecessary_containers
import "package:flutter/material.dart";
import "package:flutter_zoom_drawer/flutter_zoom_drawer.dart";
import "package:oddoc/custom_widgets/container.dart";
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';
// import "package:oddoc/custom_widgets/oddoc_text.dart";

class DashBoard extends StatelessWidget {
  const DashBoard({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          actions: [
            Container(
              child: Image.asset(
                "Assets/images/wallet 1.png",
              ),
            ),
            const OdDocText(
              text: "100 CR",
            ),
            SizedBox(
              width: MediaQuery.sizeOf(context).width * 0.02,
            ),
            Container(
              child: Image.asset(
                "Assets/images/Bell.png",
              ),
            ),
            SizedBox(
              width: MediaQuery.sizeOf(context).width * 0.02,
            ),
          ],
          centerTitle: true,
          backgroundColor: const Color(0xff1E76F9),
          title: const OdDocText(
            text: "OdDoc",
            fontweight: FontWeight.w500,
            fontsize: 18,
            clrtxt: Color(0xffFFFFFF),
          ),
          leading: IconButton(
            onPressed: () {
              ZoomDrawer.of(context)!.toggle();
            },
            icon: const Icon(
              Icons.menu,
              color: Colors.white,
            ),
          ),
        ),

        // drawer: const Drawer(),
        body: SizedBox(
          height: MediaQuery.sizeOf(context).height,
          width: MediaQuery.sizeOf(context).width,
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: MediaQuery.sizeOf(context).height * 0.03,
                ),
                Container(
                  // border: Border.all(width: 1, color: Colors.black),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 10, right: 10),
                        child: Image.asset(
                          "Assets/images/dashboard/Offer V2 (1).png",
                          width: double.infinity,
                          height: 150,
                          fit: BoxFit.fill,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  height: 1,
                  color: const Color(0xffF1F1F1),
                ),
                SizedBox(
                  height: MediaQuery.sizeOf(context).height * 0.015,
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 15, right: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      OdDocText(
                        textAlign: TextAlign.left,
                        text: "Your appointments",
                        fontsize: 15,
                        fontweight: FontWeight.w400,
                        clrtxt: Color(0xff333333),
                      ),
                      OdDocText(
                        textAlign: TextAlign.left,
                        text: "View detail",
                        fontsize: 12,
                        fontweight: FontWeight.w400,
                        clrtxt: Color(0xff4A86BE),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: MediaQuery.sizeOf(context).height * 0.015,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 8, right: 8),
                  child: CustomContainer(
                    height: 0.2,
                    width: 0.9,
                    boxclr: const Color(0xffEBF7FF),
                    borderRadius: BorderRadius.circular(5),
                    widget: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(15),
                          child: Row(
                            children: [
                              Container(
                                child: Image.asset(
                                  "Assets/images/dashboard/ellipse.png",
                                ),
                              ),
                              SizedBox(
                                  width:
                                      MediaQuery.sizeOf(context).width * 0.03),
                              Container(
                                child: const Column(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    OdDocText(
                                      textAlign: TextAlign.left,
                                      text: "Dr. Jenny Wilson                ",
                                      fontsize: 13,
                                      fontweight: FontWeight.w500,
                                      clrtxt: Color(0xff4A86BE),
                                    ),
                                    OdDocText(
                                      textAlign: TextAlign.left,
                                      text:
                                          "Dermatologist | Laser Specialist |\nCosmologist",
                                      fontsize: 10,
                                      fontweight: FontWeight.w400,
                                      clrtxt: Color(0xff4A86BE),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 15, right: 15),
                          child: CustomContainer(
                            height: 0.05,
                            width: 0.8,
                            boxclr: const Color(0xff46ADF9),
                            borderRadius: BorderRadius.circular(5),
                            widget: Row(
                              children: [
                                Row(
                                  children: [
                                    SizedBox(
                                      width: MediaQuery.sizeOf(context).width *
                                          0.04,
                                    ),
                                    Image.asset(
                                      "Assets/images/dashboard/calendar.png",
                                    ),
                                    SizedBox(
                                      width: MediaQuery.sizeOf(context).width *
                                          0.015,
                                    ),
                                    const OdDocText(
                                      textAlign: TextAlign.left,
                                      text: "Wednesday, August 22",
                                      fontsize: 10,
                                      fontweight: FontWeight.w400,
                                      clrtxt: Color(0xffFFFFFF),
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  width:
                                      MediaQuery.sizeOf(context).width * 0.04,
                                ),
                                Row(
                                  children: [
                                    Image.asset(
                                      "Assets/images/dashboard/clock.png",
                                    ),
                                    SizedBox(
                                      width: MediaQuery.sizeOf(context).width *
                                          0.015,
                                    ),
                                    const OdDocText(
                                      textAlign: TextAlign.left,
                                      text: "11:00 am to 12:00 am",
                                      fontsize: 10,
                                      fontweight: FontWeight.w400,
                                      clrtxt: Color(0xffFFFFFF),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                        )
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
                  height: MediaQuery.sizeOf(context).height * 0.015,
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 15, right: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      OdDocText(
                        textAlign: TextAlign.left,
                        text: "Recent earnings",
                        fontsize: 15,
                        fontweight: FontWeight.w400,
                        clrtxt: Color(0xff333333),
                      ),
                      OdDocText(
                        textAlign: TextAlign.left,
                        text: "View detail",
                        fontsize: 12,
                        fontweight: FontWeight.w400,
                        clrtxt: Color(0xff4A86BE),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: MediaQuery.sizeOf(context).height * 0.015,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 15, right: 15),
                  child: CustomContainer(
                    height: 0.125,
                    width: double.infinity,
                    boxclr: const Color(0xffEBF7FF),
                    borderRadius: BorderRadius.circular(5),
                    widget: Column(
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(
                            left: 8,
                            right: 8,
                            bottom: 5,
                            top: 4,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              OdDocText(
                                textAlign: TextAlign.left,
                                text: "Name         ",
                                fontsize: 10,
                                fontweight: FontWeight.w400,
                                clrtxt: Color(0xff333333),
                              ),
                              OdDocText(
                                textAlign: TextAlign.left,
                                text: "Card",
                                fontsize: 10,
                                fontweight: FontWeight.w400,
                                clrtxt: Color(0xff333333),
                              ),
                              OdDocText(
                                textAlign: TextAlign.left,
                                text: "Date",
                                fontsize: 10,
                                fontweight: FontWeight.w400,
                                clrtxt: Color(0xff333333),
                              ),
                              OdDocText(
                                textAlign: TextAlign.left,
                                text: "CR    ",
                                fontsize: 10,
                                fontweight: FontWeight.w400,
                                clrtxt: Color(0xff333333),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          height: 1,
                          color: const Color(0xffD9D9D9),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 8,
                            right: 8,
                            bottom: 5,
                            top: 4,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const OdDocText(
                                textAlign: TextAlign.left,
                                text: "Umer Farooq    ",
                                fontsize: 10,
                                fontweight: FontWeight.w400,
                                clrtxt: Color(0xff333333),
                              ),
                              Image.asset(
                                "Assets/images/dashboard/platinum.png",
                              ),
                              const OdDocText(
                                textAlign: TextAlign.left,
                                text: "05/02/23",
                                fontsize: 10,
                                fontweight: FontWeight.w400,
                                clrtxt: Color(0xff333333),
                              ),
                              const OdDocText(
                                textAlign: TextAlign.left,
                                text: "20CR",
                                fontsize: 10,
                                fontweight: FontWeight.w400,
                                clrtxt: Color(0xff333333),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          height: 1,
                          color: const Color(0xffD9D9D9),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 8,
                            right: 8,
                            bottom: 5,
                            top: 4,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const OdDocText(
                                textAlign: TextAlign.left,
                                text: "Fareed Khan    ",
                                fontsize: 10,
                                fontweight: FontWeight.w400,
                                clrtxt: Color(0xff333333),
                              ),
                              Image.asset(
                                "Assets/images/dashboard/gold.png",
                              ),
                              const OdDocText(
                                textAlign: TextAlign.left,
                                text: "05/04/23",
                                fontsize: 10,
                                fontweight: FontWeight.w400,
                                clrtxt: Color(0xff333333),
                              ),
                              const OdDocText(
                                textAlign: TextAlign.left,
                                text: "10CR",
                                fontsize: 10,
                                fontweight: FontWeight.w400,
                                clrtxt: Color(0xff333333),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          height: 1,
                          color: const Color(0xffD9D9D9),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 8,
                            right: 8,
                            bottom: 5,
                            top: 4,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const OdDocText(
                                textAlign: TextAlign.left,
                                text: "Danish Gulsher",
                                fontsize: 10,
                                fontweight: FontWeight.w400,
                                clrtxt: Color(0xff333333),
                              ),
                              Image.asset(
                                "Assets/images/dashboard/platinum.png",
                              ),
                              const OdDocText(
                                textAlign: TextAlign.left,
                                text: "04/04/23",
                                fontsize: 10,
                                fontweight: FontWeight.w400,
                                clrtxt: Color(0xff333333),
                              ),
                              const OdDocText(
                                textAlign: TextAlign.left,
                                text: "10CR",
                                fontsize: 10,
                                fontweight: FontWeight.w400,
                                clrtxt: Color(0xff333333),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: MediaQuery.sizeOf(context).height * 0.015,
                ),
                Container(
                  height: 1,
                  color: const Color(0xffF1F1F1),
                ),
                SizedBox(
                  height: MediaQuery.sizeOf(context).height * 0.015,
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 15, right: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      OdDocText(
                        textAlign: TextAlign.left,
                        text: "Card details",
                        fontsize: 15,
                        fontweight: FontWeight.w400,
                        clrtxt: Color(0xff333333),
                      ),
                      OdDocText(
                        textAlign: TextAlign.left,
                        text: "View detail",
                        fontsize: 12,
                        fontweight: FontWeight.w400,
                        clrtxt: Color(0xff4A86BE),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: MediaQuery.sizeOf(context).height * 0.015,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 15, right: 15),
                  child: CustomContainer(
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
                              Container(
                                child: const Column(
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
                              ),
                              Container(
                                child: Image.asset(
                                  "Assets/images/dashboard/goldcard.png",
                                ),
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
                ),
                SizedBox(
                  height: MediaQuery.sizeOf(context).height * 0.015,
                ),
                Container(
                  height: 1,
                  color: const Color(0xffD9D9D9),
                ),
                SizedBox(
                  height: MediaQuery.sizeOf(context).height * 0.015,
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 15, right: 15),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      OdDocText(
                        textAlign: TextAlign.left,
                        text: "Featured Doctors",
                        fontsize: 15,
                        fontweight: FontWeight.w400,
                        clrtxt: Color(0xff333333),
                      ),
                      OdDocText(
                        textAlign: TextAlign.left,
                        text: "View detail",
                        fontsize: 12,
                        fontweight: FontWeight.w400,
                        clrtxt: Color(0xff4A86BE),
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
                                          MediaQuery.sizeOf(context).height *
                                              0.02,
                                    ),
                                    Row(
                                      children: [
                                        SizedBox(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  0.02,
                                        ),
                                        Image.asset(
                                          "Assets/images/dashboard/ellipsedash1.png",
                                        ),
                                        Row(
                                          children: [
                                            SizedBox(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  0.02,
                                              height: MediaQuery.sizeOf(context)
                                                      .height *
                                                  0.02,
                                            ),
                                            Column(
                                              children: [
                                                SizedBox(
                                                  width:
                                                      MediaQuery.sizeOf(context)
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
                                                      fontweight:
                                                          FontWeight.w400,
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
                                          MediaQuery.sizeOf(context).height *
                                              0.02,
                                    ),
                                    Row(
                                      children: [
                                        SizedBox(
                                          width:
                                              MediaQuery.sizeOf(context).width *
                                                  0.02,
                                        ),
                                        Image.asset(
                                          "Assets/images/dashboard/ellipsedash1.png",
                                        ),
                                        Row(
                                          children: [
                                            SizedBox(
                                              width: MediaQuery.sizeOf(context)
                                                      .width *
                                                  0.02,
                                              height: MediaQuery.sizeOf(context)
                                                      .height *
                                                  0.02,
                                            ),
                                            Column(
                                              children: [
                                                SizedBox(
                                                  width:
                                                      MediaQuery.sizeOf(context)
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
                                                      fontweight:
                                                          FontWeight.w400,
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
                  height: MediaQuery.sizeOf(context).height * 0.07,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
