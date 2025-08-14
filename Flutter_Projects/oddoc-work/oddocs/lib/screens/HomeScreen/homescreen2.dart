// ignore_for_file: avoid_unnecessary_containers, curly_braces_in_flow_control_structures

import 'package:flutter/material.dart';

import 'package:oddoc/custom_widgets/Constant/constant.dart';

import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';
import 'package:oddoc/screens/HomeScreen/doctorlistingitemfn.dart';
// import 'package:oddoc/screens/HomeScreen/doctorlistingitemfn.dart';

class HomeScreen2 extends StatefulWidget {
  const HomeScreen2({super.key});

  @override
  State<HomeScreen2> createState() => _HomeScreen2State();
}

class _HomeScreen2State extends State<HomeScreen2> {
  @override
  // void initState() {
  //   super.initState();
  //   context.read<DoctorlistCubit>().doctorsList();
  // }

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
      body: Padding(
        padding: const EdgeInsets.only(left: 15, right: 15),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.01,
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                          color: const Color(0xffF1F1F1),
                          borderRadius: BorderRadius.circular(5)),
                      height: 40,
                      width: 85,
                      child: const Center(
                        child: OdDocText(
                          textAlign: TextAlign.left,
                          text: "Gynecologist",
                          clrtxt: Color(0xff343434),
                          fontsize: 10,
                          fontweight: FontWeight.w400,
                        ),
                      ),
                    ),
                    Container(
                      color: const Color(0xffF1F1F1),
                      height: 40,
                      width: 85,
                      child: const Center(
                        child: OdDocText(
                          textAlign: TextAlign.left,
                          text: "Dermatologis",
                          clrtxt: Color(0xff343434),
                          fontsize: 10,
                          fontweight: FontWeight.w400,
                        ),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                          color: const Color(0xffF1F1F1),
                          borderRadius: BorderRadius.circular(5)),
                      height: 40,
                      width: 85,
                      child: const Center(
                        child: OdDocText(
                          textAlign: TextAlign.left,
                          text: "Dermatologis",
                          clrtxt: Color(0xff343434),
                          fontsize: 10,
                          fontweight: FontWeight.w400,
                        ),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                          color: const Color(0xffF1F1F1),
                          borderRadius: BorderRadius.circular(5)),
                      height: 40,
                      width: 85,
                      child: const Center(
                        child: OdDocText(
                          textAlign: TextAlign.left,
                          text: "Orthopedic ..",
                          clrtxt: Color(0xff343434),
                          fontsize: 10,
                          fontweight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.01,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  color: const Color(0xffE6E6E6),
                ),
                child: TextFormField(
                  decoration: InputDecoration(
                    hintText: "Find Doctors, Specialties, Diseases",
                    border: InputBorder.none,
                    prefixIcon: Container(
                      child: Image.asset("Assets/images/search.png"),
                    ),
                    suffixIcon: Container(
                      child: Container(
                        child: Image.asset(
                          "Assets/images/edit 2.png",
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.01,
              ),
              Container(
                height: 1,
                color: const Color(0xffEAEAEA),
              ),
              SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.01,
              ),
              Container(
                height: MediaQuery.sizeOf(context).height * 0.22,
                width: MediaQuery.sizeOf(context).width * 0.95,
                color: const Color(0xffF2F2F2),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                        right: 15,
                        left: 15,
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Constants().heightboxconstant(context, 0.1),
                          Column(
                            children: [
                              Constants().heightboxconstant(context, 0.01),
                              Container(
                                child: Image.asset(
                                    "Assets/images/Ellipse 1571.png"),
                              ),
                            ],
                          ),
                          Constants().widthboxconstant(context, 0.04),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Constants().heightboxconstant(context, 0.01),
                              const OdDocText(
                                text: "Dr. Leslie Alexander",
                                clrtxt: Color(0xff333333),
                                fontsize: 18,
                                fontweight: FontWeight.w500,
                              ),
                              const OdDocText(
                                text:
                                    "Dermatologist | Laser Specialist \n|Cosmologist",
                                clrtxt: Color(0xff676767),
                                fontsize: 10,
                                fontweight: FontWeight.w500,
                              ),
                              const OdDocText(
                                text: "M.B.B.S, M.C.P.S, M.",
                                clrtxt: Color(0xff676767),
                                fontsize: 10,
                                fontweight: FontWeight.w500,
                              ),
                            ],
                          ),
                          const Spacer(),
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Constants().heightboxconstant(context, 0.01),
                              Image.asset("Assets/images/Options button.png"),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 15, right: 15),
                      child: Container(
                        decoration: BoxDecoration(
                            color: const Color(0xff5ADC3A),
                            borderRadius: BorderRadius.circular(5)),
                        height: MediaQuery.sizeOf(context).height * 0.05,
                        width: double.infinity,
                        child: Center(
                          child: Padding(
                            padding: const EdgeInsets.only(left: 10),
                            child: Container(
                              child: const OdDocText(
                                text:
                                    "Dr. Leslie Alexander is an outstanding healthcare professional. Their expertise, empathetic... Read more",
                                clrtxt: Color(0xff4C4C4C),
                                fontsize: 10,
                                fontweight: FontWeight.w400,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 15, right: 15),
                      child: Container(
                        height: MediaQuery.sizeOf(context).height * 0.04,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: const Color(0xffEEA10D),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset("Assets/images/homeapintclnd.png"),
                            Constants().widthboxconstant(context, 0.02),
                            const OdDocText(
                              text: "Book appointment",
                              clrtxt: Color(0xffFFFFFF),
                              fontsize: 10,
                              fontweight: FontWeight.w500,
                              fontfamily: "Poppion",
                            ),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.03,
              ),
              // BlocBuilder<DoctorlistCubit, DoctorlistState>(
              //   builder: (context, state) {
              //     if (state is DoctorlistLoaded) {
              //       final doctorlist = state.doctorApointmentList;
              //       List<Widget> doctorWidgets = [];
              //       if (doctorlist.profiles != null)
              //         for (int i = 0; i < doctorlist.profiles!.length; i++) {
              //           // Extract data for the current profile
              //           String imgPath =
              //               "http://odservices.oddial.com/${doctorlist.profiles![i].image}";
              //           String headingTxt =
              //               'Dr. ${doctorlist.profiles![i].firstName} ${doctorlist.profiles![i].lastName}';
              //           String detailTxt = '${doctorlist.profiles![i].title} ';
              //           String educationText =
              //               '${doctorlist.profiles![i].education}';
              //           doctorWidgets.add(
              //             doctorListAppiontment(
              //               profile: doctorlist.profiles![i],
              //               context: context,
              //               imgpath: imgPath,
              //               headingtxt: headingTxt,
              //               detailtxt: detailTxt,
              //               education: educationText,
              //             ),
              //           );
              //         }
              //       return Column(
              //         children: doctorWidgets,
              //       );
              //     }
              //  return doctorListAppiontment(
              //         context: context,
              //         imgpath:
              //             "http://odservices.oddial.com/${doctorlist.profiles![0].image}",
              //         headingtxt:
              //             "Dr. ${doctorlist.profiles![0].firstName} ${doctorlist.profiles![0].lastName}",
              //         detailtxt: "${doctorlist.profiles![0].title}",
              //         education: "${doctorlist.profiles![0].education}");
              //   }
              //     return const CircularProgressIndicator();
              //   },
              // ),
              SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.03,
              ),
              doctorListAppiontment(
                context: context,
                imgpath: "Assets/images/homedoctori.png",
                headingtxt: "Dr. Wade Warren",
                detailtxt: "Dermatologist | Laser Specialist |\nCosmologist",
              ),
              SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.03,
              ),
              doctorListAppiontment(
                context: context,
                imgpath: "Assets/images/homedoctorii.png",
                headingtxt: "Dr. Jacob Jones",
                detailtxt: "Dermatologist | Laser Specialist \n|Cosmologist",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
