import 'package:date_picker_timeline/date_picker_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:oddoc/cubit/doctorslist/doctorlist_cubit.dart';
import 'package:oddoc/custom_widgets/Constant/constant.dart';
import 'package:oddoc/custom_widgets/LoginContant/buttonlas.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';
import 'package:oddoc/models/doctorlistmodel.dart';
import 'package:oddoc/screens/HomeScreen/dataandtimecustomfn.dart';

class HomeScreenii extends StatefulWidget {
  const HomeScreenii({super.key, this.profiles});

  final Profiles? profiles;

  @override
  State<HomeScreenii> createState() => _HomeScreeniiState();
}

class _HomeScreeniiState extends State<HomeScreenii> {
  String? firstDate;
  @override
  void initState() {
    super.initState();
    firstDate = DateTime.now().toString();
    context.read<DoctorlistCubit>().data(firstDate.toString());
  }

  String? selectdate;
  int currentIndex = 0;
  List<String> list1 = [
    "2:00-2:30pm",
    "3:00-3:30pm",
    "4:00-4:30pm",
    "5:00-5:30pm",
    "6:00-6:30pm",
    "7:00-7:30pm",
    "8:00-8:30pm",
    "9:00-9:30pm",
    // "10:00-10:30pm"
  ];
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
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 15, right: 15, top: 10),
                child: Card(
                  elevation: 0.7,
                  child: Container(
                    color: const Color(0xffFFFFFF),
                    child: Column(
                      children: [
                        SizedBox(
                          height: MediaQuery.sizeOf(context).height * 0.03,
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 15, right: 15),
                          child: Container(
                            height: 200,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                            ),
                            width: double.infinity,
                            child:
                                Image.asset("Assets/images/rectanglehome.png"),
                            // Image.network(
                            //   // "http://odservices.oddial.com/${widget.profiles!.image}",
                            //   fit: BoxFit.fill,
                            // ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 15, right: 15),
                          child: Row(
                            children: [
                              const Expanded(
                                child: OdDocText(
                                  text: "Dr Alexander",
                                  // "Dr. ${widget.profiles!.firstName} Alexander",
                                  clrtxt: Color(0xff333333),
                                  fontsize: 15,
                                  fontweight: FontWeight.w500,
                                ),
                              ),
                              const Spacer(),
                              Row(
                                children: [
                                  SizedBox(
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.03,
                                  ),
                                  Image.asset(
                                    "Assets/images/dashboard/stardash.png",
                                  ),
                                  SizedBox(
                                    width:
                                        MediaQuery.sizeOf(context).width * 0.01,
                                  ),
                                  const OdDocText(
                                    text: "4.5 (122 reviews)",
                                    clrtxt: Color(0xff323232),
                                    fontsize: 13,
                                    fontweight: FontWeight.w400,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Constants().heightboxconstant(context, 0.006),
                        const Padding(
                          padding: EdgeInsets.only(left: 15, right: 15),
                          child: Align(
                            alignment: Alignment.topLeft,
                            child: OdDocText(
                              text:
                                  "Dermatologist | Laser Specialist \n|Cosmologist",
                              clrtxt: Color(0xff676767),
                              fontsize: 10,
                              fontweight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Constants().heightboxconstant(context, 0.004),
                        Padding(
                          padding: const EdgeInsets.only(left: 15, right: 15),
                          child: Container(
                            height: 1,
                            color: const Color(0xffAAAAAA),
                          ),
                        ),
                        Constants().heightboxconstant(context, 0.004),
                        Padding(
                          padding: const EdgeInsets.only(left: 15, right: 15),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                children: [
                                  Image.asset(
                                    "Assets/images/homeivpici.png",
                                  ),
                                  Constants().heightboxconstant(context, 0.008),
                                  const OdDocText(
                                    text: "\$250.0",
                                    clrtxt: Color(0xff333333),
                                    fontsize: 12,
                                    fontweight: FontWeight.w500,
                                  ),
                                  // Constants().heightboxconstant(context, 0.002),
                                  const OdDocText(
                                    text: "Reg. Fee",
                                    clrtxt: Color(0xff7F7F7F),
                                    fontsize: 12,
                                    fontweight: FontWeight.w400,
                                  ),
                                ],
                              ),
                              //change the image
                              Column(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Image.asset(
                                    "Assets/images/homeivpiciii.png",
                                  ),
                                  Constants().heightboxconstant(context, 0.008),
                                  const OdDocText(
                                    text: "3% OFF",
                                    clrtxt: Color(0xff333333),
                                    fontsize: 12,
                                    fontweight: FontWeight.w500,
                                  ),
                                  // Constants().heightboxconstant(context, 0.002),
                                  const OdDocText(
                                    text: "With Card",
                                    clrtxt: Color(0xff7F7F7F),
                                    fontsize: 12,
                                    fontweight: FontWeight.w400,
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  Image.asset(
                                    "Assets/images/homeivpiciv.png",
                                  ),
                                  // Constants().heightboxconstant(context, 0.01),
                                  const OdDocText(
                                    text: "\$22.00",
                                    clrtxt: Color(0xff333333),
                                    fontsize: 12,
                                    fontweight: FontWeight.w500,
                                  ),
                                  // Constants().heightboxconstant(context, 0.002),
                                  const OdDocText(
                                    text: "After Discount",
                                    clrtxt: Color(0xff7F7F7F),
                                    fontsize: 12,
                                    fontweight: FontWeight.w400,
                                  ),
                                ],
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
              Constants().heightboxconstant(context, 0.008),
              const Padding(
                padding: EdgeInsets.only(left: 15, right: 15),
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: OdDocText(
                    text: "Choose a date & time",
                    clrtxt: Color(0xff7F7F7F),
                    fontsize: 14,
                    fontweight: FontWeight.w500,
                  ),
                ),
              ),
              Constants().heightboxconstant(context, 0.008),
              Container(
                // height: MediaQuery.sizeOf(context).height * 0.14,
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(
                    width: 1,
                    color: const Color(0xff46ADF9),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    BlocBuilder<DoctorlistCubit, DoctorlistState>(
                      builder: (context, state) {
                        return DatePicker(
                          DateTime.now(),
                          initialSelectedDate: DateTime.now(),
                          selectionColor: Colors.black,
                          selectedTextColor: Colors.white,
                          onDateChange: (date) {
                            context
                                .read<DoctorlistCubit>()
                                .data(date.toString());
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
              Constants().heightboxconstant(context, 0.015),
              Padding(
                padding: const EdgeInsets.only(left: 15, right: 15),
                child: Column(
                  children: [
                    SizedBox(
                      height: 200,
                      child: GridView.count(
                        crossAxisCount: 2,
                        childAspectRatio: 3,
                        mainAxisSpacing: 1.0,
                        crossAxisSpacing: 1.0,
                        children: List.generate(list1.length, (index) {
                          return SizedBox(
                            height: 50,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: InkWell(
                                onTap: () {
                                  setState(() {
                                    currentIndex = index;
                                    context
                                        .read<DoctorlistCubit>()
                                        .timeX(list1[index].toString());
                                  });
                                },
                                child: dataAndTimeSelection(
                                    boxclr: currentIndex == index
                                        ? Colors.blue
                                        : const Color(0xffEDEDED),
                                    context: context,
                                    time: list1[index]),
                              ),
                            ),
                          );
                        }),
                      ),
                    ),
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   children: [
                    // Container(
                    //   height: MediaQuery.sizeOf(context).height * 0.04,
                    //   width: MediaQuery.sizeOf(context).width * 0.45,
                    //   decoration: BoxDecoration(
                    //     color: Color(0xffEDEDED),
                    //     borderRadius: BorderRadius.circular(5),
                    //   ),
                    //   child: Center(
                    //     child: OdDocText(
                    //       text: "2:00-2:30pm",
                    //       clrtxt: Color(0xff4D4D4D),
                    //       fontsize: 12,
                    //       fontweight: FontWeight.w400,
                    //     ),
                    //   ),
                    // ),
                    // dataAndTimeSelection(context: context, time: "2:00-2:30pm"),
                    // dataAndTimeSelection(context: context, time: "2:30-3:00pm"),
                    //   ],
                    // ),
                    Constants().heightboxconstant(context, 0.015),
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    // children: [
                    // dataAndTimeSelection(context: context, time: "3:00-3:30pm"),
                    // dataAndTimeSelection(context: context, time: "3:30-4:00pm"),
                    //   ],
                    // ),
                    // Constants().heightboxconstant(context, 0.015),
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   children: [
                    // dataAndTimeSelection(context: context, time: "3:00-3:30pm"),
                    // dataAndTimeSelection(
                    //   context: context,
                    //   time: "3:30-4:00pm",
                    //   boxclr: const Color(0xff46ADF9),
                    //   txtclr: const Color(0xffFFFFFF),
                    // ),
                    // //   ],
                    // ),
                    Constants().heightboxconstant(context, 0.015),
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    // //   children: [
                    // dataAndTimeSelection(context: context, time: "3:00-3:30pm"),
                    // dataAndTimeSelection(context: context, time: "3:30-4:00pm"),
                    //   ],
                    // ),
                    Constants().heightboxconstant(context, 0.02),
                    BlocBuilder<DoctorlistCubit, DoctorlistState>(
                      builder: (context, state) {
                        if (state is DoctorLoading) {
                          return const CircularProgressIndicator();
                        } else if (state is DoctorLoaded) {
                          return InkWell(
                            onTap: () {
                              context
                                  .read<DoctorlistCubit>()
                                  .doctorsappointment(
                                      widget.profiles!.id.toString());
                            },
                            child: const ButtonLAS(
                              text: "Confirm Appointment",
                            ),
                          );
                        }
                        return InkWell(
                          onTap: () {
                            context.read<DoctorlistCubit>().doctorsappointment(
                                widget.profiles!.id.toString());
                          },
                          child: const ButtonLAS(
                            text: "Confirm Appointment",
                          ),
                        );
                      },
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
