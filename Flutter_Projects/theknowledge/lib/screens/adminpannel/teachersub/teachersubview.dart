import 'package:flutter/material.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/screens/adminpannel/customappbart.dart';
import 'package:theknowledge/utills/utills.dart';

class AssignedSubject extends StatelessWidget {
  const AssignedSubject({super.key});

  @override
  Widget build(BuildContext context) {
    // final teacherlist = [
    //   'Ahmed Khan',
    //   'Hamza Ali',
    //   'Abubakar',
    // ];

    final teachersubject = [
      "English\n9th",
      "English\n3th",
      "English\n1th",
      "English\n2th",
      "English\n4th",
      "English\n6th",
      "English\n6th",
    ];

    final teacherspecilization = [
      "icon",
      "BBA",
      "MBA",
      "icon",
      "BBA",
      "MBA",
      "icon",
    ];

    // final listsub1 = [
    //   "physics\n9th",
    //   "Chemistry\n9th",
    //   "Enghish\n9th",
    // ];

    // final listsub2 = [
    //   "physics\n9th",
    //   "Chemistry\n10th",
    //   "Enghish\n7th",
    // ];

    // final listsub3 = [
    //   "physics\n9th",
    //   "Chemistry\n10th",
    //   "Enghish\n7th",
    // ];

    // final listsub4 = [
    //   "physics\n9th"
    //   "Chemistry\n10th"
    //   "Enghish\n7th"
    // ];

    // List<List<String>> listsubject = [
    //   "ahmed" =  [
    //     "Enghis\nClass7th",
    //     "Physic\nClass5th",
    //     "English\nClass4",
    //   ],
    //   [
    //     "Enghis\nClass3th",
    //     "Physic\nClass2th",
    //     "English\nClass1th",
    //   ],
    //   [
    //     "Enghis\nClass11th",
    //     "Physic\nClass12th",
    //     "English\nClass11th",
    //   ],
    // ];

    final utils = Utils(context);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            customAppBar(
              context: context,
              appbartxt: "Subject Assigne",
            ),
            // Container(
            //   height: utils.height(context, 0.1),
            //   width: double.infinity,
            //   color: Colors.green,
            //   child: Center(
            //     child: customText(
            //       context: context,
            //       text: "Subject Assigne",
            //       textclr: Colors.white,
            //       fontSize: 25,
            //       fontWeight: FontWeight.w500,
            //     ),
            //   ),
            // ),
            const SizedBox(
              height: 20,
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                    color: Colors.transparent,
                    border: Border.all(width: 1),
                    borderRadius: BorderRadius.circular(10)),
                child: Row(
                  children: [
                    const SizedBox(
                      width: 25,
                    ),
                    customText(
                      context: context,
                      text: "Teacher Name",
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                    const SizedBox(
                      width: 400,
                    ),
                    customText(
                      context: context,
                      text: "Subject",
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                    const SizedBox(
                      width: 350,
                    ),
                    customText(
                      context: context,
                      text: "Degrees/Certificates",
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: utils.height(context, 0.2),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 236, 218, 212),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    SizedBox(
                      width: utils.width(context, 0.02),
                    ),
                    Container(
                      height: 100,
                      width: 100,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.green,
                      ),
                      child: Center(
                        child: customText(
                          context: context,
                          text: "Ali Raza",
                          fontSize: 25,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: utils.width(context, 0.12),
                    ),
                    Container(
                      width: 600,
                      decoration: BoxDecoration(
                        // border: Border.all(width: 1, color: Colors.black),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: List.generate(
                            teachersubject.length,
                            (index) => Container(
                              height: 100,
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 231, 225, 225),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: utils.width(context, 0.02),
                                  ),
                                  Container(
                                    height: 80,
                                    width: 100,
                                    decoration: BoxDecoration(
                                      color: Colors.blue,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Center(
                                      child: customText(
                                          context: context,
                                          text: teachersubject[index],
                                          fontSize: 20,
                                          fontWeight: FontWeight.w300),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 100,
                    ),
                    Container(
                      width: 200,
                      decoration: BoxDecoration(
                        // border: Border.all(width: 1, color: Colors.black),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: List.generate(
                            teachersubject.length,
                            (index) => Container(
                              height: 100,
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 231, 225, 225),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: utils.width(context, 0.02),
                                  ),
                                  Container(
                                    height: 40,
                                    width: 100,
                                    decoration: BoxDecoration(
                                      color: Colors.blue,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Center(
                                      child: customText(
                                          context: context,
                                          text: teacherspecilization[index],
                                          fontSize: 20,
                                          fontWeight: FontWeight.w300),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
