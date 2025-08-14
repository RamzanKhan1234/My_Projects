import 'package:flutter/material.dart';
import 'package:theknowledge/customwidget/attendancemonth.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/utills/utills.dart';

class Attendance extends StatelessWidget {
  const Attendance({super.key});

  @override
  Widget build(BuildContext context) {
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
            height: utils.height(context, 0.05),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10, right: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Image.asset(
                  "assets/images/attendance/calendar.png",
                  height: 80,
                ),
                // SizedBox(
                //   width: utils.width(context, 0.02),
                // ),
                Center(
                  child: customText(
                      context: context,
                      text: "Months",
                      fontSize: 35,
                      fontWeight: FontWeight.w600),
                ),
                // Spacer(),
                Center(
                  child: customText(
                      context: context,
                      text: "2024",
                      fontSize: 35,
                      fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          SizedBox(
            height: utils.height(context, 0.02),
          ),
          Container(
            color: Colors.black,
            height: 1,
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
                    attendanceMonth(
                        context: context, text: "January", clr: Colors.purple),
                    const Spacer(),
                    attendanceMonth(
                        context: context, text: "Febrary", clr: Colors.green),
                  ],
                ),
                SizedBox(
                  height: utils.height(context, 0.01),
                ),
                Row(
                  children: [
                    attendanceMonth(
                        context: context,
                        text: "March",
                        clr: const Color.fromARGB(255, 75, 171, 178)),
                    const Spacer(),
                    attendanceMonth(
                        context: context,
                        text: "April",
                        clr: const Color.fromARGB(255, 197, 243, 197)),
                  ],
                ),
                SizedBox(
                  height: utils.height(context, 0.01),
                ),
                Row(
                  children: [
                    attendanceMonth(
                        context: context,
                        text: "May",
                        clr: const Color.fromARGB(255, 92, 114, 80)),
                    const Spacer(),
                    attendanceMonth(
                        context: context,
                        text: "June",
                        clr: const Color.fromARGB(255, 71, 79, 71)),
                  ],
                ),
                SizedBox(
                  height: utils.height(context, 0.01),
                ),
                Row(
                  children: [
                    attendanceMonth(
                        context: context,
                        text: "July",
                        clr: const Color.fromARGB(255, 127, 160, 108)),
                    const Spacer(),
                    attendanceMonth(
                        context: context,
                        text: "Agust",
                        clr: const Color.fromARGB(255, 107, 122, 107)),
                  ],
                ),
                SizedBox(
                  height: utils.height(context, 0.01),
                ),
                Row(
                  children: [
                    attendanceMonth(
                        context: context,
                        text: "Septamber",
                        clr: const Color.fromARGB(255, 135, 176, 113)),
                    const Spacer(),
                    attendanceMonth(
                        context: context,
                        text: "Octor",
                        clr: const Color.fromARGB(255, 136, 161, 136)),
                  ],
                ),
                SizedBox(
                  height: utils.height(context, 0.01),
                ),
                Row(
                  children: [
                    attendanceMonth(
                        context: context,
                        text: "Novermber",
                        clr: const Color.fromARGB(255, 142, 183, 119)),
                    const Spacer(),
                    attendanceMonth(
                        context: context,
                        text: "Decmber",
                        clr: const Color.fromARGB(255, 120, 148, 120)),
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
