import 'package:flutter/material.dart';
import 'package:theknowledge/customwidget/adminbtn.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/screens/adminpannel/customappbart.dart';
import 'package:theknowledge/utills/utills.dart';

class TeacherSubject extends StatelessWidget {
  const TeacherSubject({super.key});

  @override
  Widget build(BuildContext context) {
    List classlist = [
      "Class 1",
      "Class 2",
      "Class 3",
      "Class 4",
      "Class 5",
      "Class 6",
      "Class 7",
      "Class 8",
      "Class 9",
      "Class 10",
    ];

    List classsubject = [
      "English",
      "Urdu",
      "Mathe",
      "Physics",
      "Chemistry",
      "Social Study",
      "Pak Study",
      "Islaymat",
      "Accounting",
      "Marketing",
    ];

    List classteachers = [
      "Babar Khan",
      "Ahmed",
      "Khadija",
      "Abid",
      "Yasir",
      "Waseem",
      "Muhammad Ali",
      "Waleed",
      "Nimra",
      "Mahad",
    ];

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
              height: 10,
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
                          text: "Select\nClass",
                          fontSize: 25,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: utils.width(context, 0.12),
                    ),
                    Container(
                      width: 900,
                      decoration: const BoxDecoration(),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: List.generate(
                            classlist.length,
                            (index) => Container(
                              height: 100,
                              decoration: BoxDecoration(
                                  color:
                                      const Color.fromARGB(255, 231, 225, 225),
                                  borderRadius: BorderRadius.circular(10)),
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
                                          text: classlist[index],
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
                          text: "Select\nSubject",
                          fontSize: 25,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: utils.width(context, 0.12),
                    ),
                    Container(
                      decoration: const BoxDecoration(),
                      width: 900,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: List.generate(
                            classlist.length,
                            (index) => Container(
                              height: 100,
                              decoration: BoxDecoration(
                                  color:
                                      const Color.fromARGB(255, 231, 225, 225),
                                  borderRadius: BorderRadius.circular(10)),
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: utils.width(context, 0.02),
                                  ),
                                  Container(
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: Colors.blue,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Center(
                                      child: customText(
                                          context: context,
                                          text: "   ${classsubject[index]}   ",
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
                          text: "Select\nTeacher",
                          fontSize: 25,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: utils.width(context, 0.12),
                    ),
                    Container(
                      decoration: const BoxDecoration(),
                      width: 900,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: List.generate(
                            classlist.length,
                            (index) => Container(
                              height: 100,
                              decoration: BoxDecoration(
                                  color:
                                      const Color.fromARGB(255, 231, 225, 225),
                                  borderRadius: BorderRadius.circular(10)),
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: utils.width(context, 0.02),
                                  ),
                                  Container(
                                    height: 40,
                                    decoration: BoxDecoration(
                                      color: Colors.blue,
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: Center(
                                      child: customText(
                                          context: context,
                                          text: "   ${classteachers[index]}   ",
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
            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: adminbtn(
                context: context,
                text: "View Assigned Subject",
                btnwidth: double.infinity,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: adminbtn(
                context: context,
                text: "Done",
                btnwidth: double.infinity,
              ),
            ),
            const SizedBox(
              height: 5,
            )
          ],
        ),
      ),
    );
  }
}
