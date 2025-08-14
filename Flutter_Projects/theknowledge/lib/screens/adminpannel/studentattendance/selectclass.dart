import 'package:flutter/material.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/screens/adminpannel/customappbart.dart';

class StudentAttendance extends StatelessWidget {
  const StudentAttendance({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            customAppBar(
              context: context,
              appbartxt: "Student Attendance",
            ),
            const SizedBox(
              height: 70,
            ),
            customText(
              context: context,
              text: "Select Class",
              fontSize: 25,
              fontWeight: FontWeight.w500,
            ),
            const SizedBox(
              height: 30,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                className(
                  context: context,
                  clsname: "Class 1",
                ),
                const SizedBox(
                  width: 10,
                ),
                className(
                  context: context,
                  clsname: "Class 2",
                ),
                const SizedBox(
                  width: 10,
                ),
                className(
                  context: context,
                  clsname: "Class 3",
                ),
                const SizedBox(
                  width: 10,
                ),
                className(
                  context: context,
                  clsname: "Class 4",
                ),
                const SizedBox(
                  width: 10,
                ),
                className(
                  context: context,
                  clsname: "Class 5",
                ),
                const SizedBox(
                  width: 10,
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                className(
                  context: context,
                  clsname: "Class 6",
                ),
                const SizedBox(
                  width: 10,
                ),
                className(
                  context: context,
                  clsname: "Class 7",
                ),
                const SizedBox(
                  width: 10,
                ),
                className(
                  context: context,
                  clsname: "Class 8",
                ),
                const SizedBox(
                  width: 10,
                ),
                className(
                  context: context,
                  clsname: "Class 9",
                ),
                const SizedBox(
                  width: 10,
                ),
                className(
                  context: context,
                  clsname: "Class 10",
                ),
                const SizedBox(
                  width: 10,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

className({
  required BuildContext context,
  String? clsname,
}) {
  return Container(
    width: 150,
    height: 100,
    decoration: BoxDecoration(
      color: Colors.blue,
      borderRadius: BorderRadius.circular(10),
    ),
    child: Center(
      child: customText(
          context: context,
          text: clsname,
          fontSize: 20,
          fontWeight: FontWeight.w500),
    ),
  );
}
