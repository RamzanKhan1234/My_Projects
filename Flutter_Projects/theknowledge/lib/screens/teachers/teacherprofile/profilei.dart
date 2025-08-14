import 'package:flutter/material.dart';
import 'package:theknowledge/customwidget/custombutton.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/customwidget/customtextformfeild.dart';
import 'package:theknowledge/utills/utills.dart';

class TeacherProfileI extends StatelessWidget {
  const TeacherProfileI({super.key});

  @override
  Widget build(BuildContext context) {
    final utils = Utils(context);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset("assets/images/profile/teacherprofileii.png"),
              Padding(
                padding: const EdgeInsets.only(left: 10, right: 10),
                child: Column(
                  children: [
                    SizedBox(
                      height: utils.height(context, 0.04),
                    ),
                    customText(
                      context: context,
                      text: "Teacher Detail",
                      fontSize: 25,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(
                      height: utils.height(context, 0.04),
                    ),
                    customTextFormFeild(
                      context: context,
                      labletext: "first name",
                    ),
                    SizedBox(
                      height: utils.height(context, 0.01),
                    ),
                    customTextFormFeild(
                      context: context,
                      labletext: "middle name",
                    ),
                    SizedBox(
                      height: utils.height(context, 0.01),
                    ),
                    customTextFormFeild(
                      context: context,
                      labletext: "last name",
                    ),
                    SizedBox(
                      height: utils.height(context, 0.01),
                    ),
                    customTextFormFeild(
                      context: context,
                      labletext: "gender",
                    ),
                    SizedBox(
                      height: utils.height(context, 0.01),
                    ),
                    customTextFormFeild(
                      context: context,
                      labletext: "age",
                    ),
                    SizedBox(
                      height: utils.height(context, 0.01),
                    ),
                    customTextFormFeild(
                      context: context,
                      labletext: "specilzation",
                    ),
                    SizedBox(
                      height: utils.height(context, 0.01),
                    ),
                    customTextFormFeild(
                      context: context,
                      labletext: "Address1",
                    ),
                    SizedBox(
                      height: utils.height(context, 0.01),
                    ),
                    customTextFormFeild(
                      context: context,
                      labletext: "Address2",
                    ),
                    SizedBox(
                      height: utils.height(context, 0.01),
                    ),
                    customTextFormFeild(
                      context: context,
                      labletext: "joining date",
                    ),
                    SizedBox(
                      height: utils.height(context, 0.01),
                    ),
                    Container(
                      height: utils.height(context, 0.2),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: customText(
                          context: context,
                          text: "Front Image",
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          textclr: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: utils.height(context, 0.01),
                    ),
                    Container(
                      height: utils.height(context, 0.2),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: customText(
                          context: context,
                          text: "Back Image",
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          textclr: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: utils.height(context, 0.01),
                    ),
                    Container(
                      height: utils.height(context, 0.2),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: customText(
                          context: context,
                          text: "certification/degrees",
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          textclr: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: utils.height(context, 0.04),
                    ),
                    custombutton(context, "Submit"),
                    SizedBox(
                      height: utils.height(context, 0.04),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
