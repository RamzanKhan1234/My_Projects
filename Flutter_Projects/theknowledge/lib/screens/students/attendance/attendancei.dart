import 'package:flutter/material.dart';
import 'package:theknowledge/customwidget/dashboardiheading.dart';
import 'package:theknowledge/customwidget/dashboardisubheading.dart';
import 'package:theknowledge/utills/utills.dart';

class AttendanceI extends StatelessWidget {
  const AttendanceI({super.key});

  @override
  Widget build(BuildContext context) {
    final dates = [
      "1-01-2024",
      "1-01-2024",
      "1-01-2024",
      "1-01-2024",
      "1-01-2024",
      "1-01-2024",
      "1-01-2024",
      "1-01-2024",
      "1-01-2024",
      "1-01-2024",
    ];
    final attendance = [
      "appsant",
      "appsant",
      "presenst",
      "presenst",
      "presenst",
      "presenst",
      "presenst",
      "appsant",
      "presenst",
      "appsant",
    ];

    final utils = Utils(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text("Attendance"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          SizedBox(
            height: utils.height(context, 0.01),
          ),
          Center(
            child: Container(
              height: 200,
              width: 200,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color.fromARGB(255, 227, 248, 227),
              ),
              child: const Icon(
                Icons.person,
                size: 120,
              ),
            ),
          ),
          SizedBox(
            height: utils.height(context, 0.02),
          ),
          Container(
            height: 1,
            color: Colors.black,
          ),
          SizedBox(
            height: utils.height(context, 0.02),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10, right: 10),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    dashBoardIHeading(context: context, text: "Student Name:"),
                    dashBoardISubHeading(context: context, text: "Hamze Kaser")
                  ],
                ),
                SizedBox(
                  height: utils.height(context, 0.01),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    dashBoardIHeading(context: context, text: "Subject Name:"),
                    dashBoardISubHeading(context: context, text: "Physics")
                  ],
                ),
                SizedBox(
                  height: utils.height(context, 0.05),
                ),
              ],
            ),
          ),
          Container(
            height: 110,
            width: double.infinity,
            color: const Color.fromARGB(255, 83, 204, 72),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.bottomLeft,
                        child: Text("Dates:"),
                      ),
                      Align(
                        alignment: Alignment.bottomLeft,
                        child: Text("Attendance:"),
                      ),
                    ],
                  ),
                  Row(
                    children: List.generate(
                      attendance.length,
                      (index) => Row(
                        children: [
                          const SizedBox(
                            width: 15,
                          ),
                          Container(
                            height: 70,
                            width: 120,
                            decoration: BoxDecoration(
                                color: Colors.yellow,
                                borderRadius: BorderRadius.circular(10)),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(dates[index]),
                                Text(attendance[index]),
                              ],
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
        ],
      ),
    );
  }
}
