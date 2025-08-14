import 'package:flutter/material.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/screens/adminpannel/customappbart.dart';

class StudentSection extends StatelessWidget {
  const StudentSection({super.key});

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
              height: 30,
            ),
            customText(
              context: context,
              text: "Select Section",
              fontSize: 25,
              fontWeight: FontWeight.w500,
            ),
            const SizedBox(
              height: 30,
            ),
            className(
              context: context,
              clsname: "Section A",
            ),
            const SizedBox(
              height: 10,
            ),
            className(
              context: context,
              clsname: "Section B",
            ),
            const SizedBox(
              height: 10,
            ),
            className(
              context: context,
              clsname: "Section C",
            ),
            const SizedBox(
              height: 10,
            ),
            className(
              context: context,
              clsname: "Section D",
            ),
            const SizedBox(
              height: 10,
            ),
            className(
              context: context,
              clsname: "Section E",
            ),
            const SizedBox(
              height: 10,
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
    width: 200,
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
        fontWeight: FontWeight.w500,
      ),
    ),
  );
}
