import 'package:flutter/material.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/customwidget/customtextformfeild.dart';
import 'package:theknowledge/utills/utills.dart';

class TeacherProfileIV extends StatelessWidget {
  const TeacherProfileIV({super.key});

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
                      text: "Upload A Picture",
                      fontSize: 25,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(
                      height: utils.height(context, 0.02),
                    ),
                    Container(
                      height: 200,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadiusDirectional.circular(10)),
                      child: Center(
                        child: customText(
                          context: context,
                          text: "ID Card Front",
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          textclr: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: utils.height(context, 0.02),
                    ),
                    Container(
                      height: 200,
                      width: double.infinity,
                      decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadiusDirectional.circular(10)),
                      child: Center(
                        child: customText(
                          context: context,
                          text: "ID Card Back",
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          textclr: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: utils.height(context, 0.02),
                    ),
                    customText(
                      context: context,
                      text: "Residensial Address",
                      fontSize: 25,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(
                      height: utils.height(context, 0.02),
                    ),
                    customTextFormFeild(
                      context: context,
                      labletext: "Enter Here",
                    ),
                    SizedBox(
                      height: utils.height(context, 0.02),
                    ),
                    customTextFormFeild(
                      context: context,
                      labletext: "Enter Here",
                    ),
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
