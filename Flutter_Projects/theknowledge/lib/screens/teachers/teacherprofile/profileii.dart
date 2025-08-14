import 'package:flutter/material.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/customwidget/customtextformfeild.dart';
import 'package:theknowledge/utills/utills.dart';

class TeacherProfileII extends StatelessWidget {
  const TeacherProfileII({super.key});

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
                      text: "Select Gender",
                      fontSize: 25,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(
                      height: utils.height(context, 0.04),
                    ),
                    Row(
                      children: [
                        Card(
                          elevation: 5,
                          child: Container(
                            height: 180,
                            decoration: BoxDecoration(
                              color: Colors.green,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            width: utils.width(context, 0.45),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Image.asset(
                                  "assets/images/profile/teacherprofileiii.png",
                                  height: 100,
                                  width: 100,
                                ),
                                customText(
                                  context: context,
                                  text: "Male",
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                ),
                                const Icon(Icons.done)
                              ],
                            ),
                          ),
                        ),
                        Card(
                          elevation: 5,
                          child: Container(
                            height: 180,
                            decoration: BoxDecoration(
                              // color: Colors.green,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            width: utils.width(context, 0.45),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Image.asset(
                                  "assets/images/profile/teacherprofileiv.png",
                                  height: 100,
                                  width: 100,
                                ),
                                customText(
                                  context: context,
                                  text: "FeMale",
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                ),
                                // const Icon(Icons.done)
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: utils.height(context, 0.04),
                    ),
                    customText(
                      context: context,
                      text: "Enter Date Of Birth",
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
