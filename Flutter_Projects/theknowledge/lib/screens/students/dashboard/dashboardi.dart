import 'package:flutter/material.dart';
import 'package:theknowledge/customwidget/dashboardicon.dart';
import 'package:theknowledge/customwidget/dashboardiheading.dart';
import 'package:theknowledge/customwidget/dashboardisubheading.dart';
import 'package:theknowledge/utills/utills.dart';

class DashBoardI extends StatelessWidget {
  const DashBoardI({super.key});

  @override
  Widget build(BuildContext context) {
    final utils = Utils(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text("Home"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          SizedBox(
            height: utils.height(context, 0.02),
          ),
          Padding(
            padding: const EdgeInsets.only(
              left: 10,
              right: 10,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                dashBoardIHeading(context: context, text: "Teacher Name:"),
                dashBoardISubHeading(context: context, text: "Hamza Cheena"),
              ],
            ),
          ),
          SizedBox(
            height: utils.height(context, 0.01),
          ),
          Padding(
            padding: const EdgeInsets.only(
              left: 10,
              right: 10,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                dashBoardIHeading(context: context, text: "Subject Name:"),
                dashBoardISubHeading(context: context, text: "Physics"),
              ],
            ),
          ),
          SizedBox(
            height: utils.height(context, 0.01),
          ),
          // dashBoardIcon(context: context, text: "hello"),
          Padding(
            padding: const EdgeInsets.only(
              left: 10,
              right: 10,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                dashBoardIHeading(context: context, text: "Student Name:"),
                dashBoardISubHeading(context: context, text: "Hamza Shah"),
              ],
            ),
          ),
          SizedBox(
            height: utils.height(context, 0.02),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10, right: 10),
            child: Column(
              children: [
                Row(
                  children: [
                    dashBoardIcon(
                      context: context,
                      text: "Attendace",
                      imgpath: "assets/images/dashboard/dashboardi.png",
                    ),
                    const Spacer(),
                    dashBoardIcon(
                      context: context,
                      text: "Class Work",
                      imgpath: "assets/images/dashboard/dashboardii.png",
                    ),
                  ],
                ),
                SizedBox(
                  height: utils.height(context, 0.01),
                ),
                Row(
                  children: [
                    dashBoardIcon(
                      context: context,
                      text: "Class Work",
                      imgpath: "assets/images/dashboard/dashboardiii.png",
                    ),
                    const Spacer(),
                    dashBoardIcon(
                      context: context,
                      text: "Test Result",
                      imgpath: "assets/images/dashboard/dashboardiv.png",
                    ),
                  ],
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
