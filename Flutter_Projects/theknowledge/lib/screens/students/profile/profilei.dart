import 'package:flutter/material.dart';
import 'package:theknowledge/customwidget/custombutton.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/customwidget/customtextformfeild.dart';
import 'package:theknowledge/utills/utills.dart';

class ProfileI extends StatelessWidget {
  const ProfileI({super.key});

  @override
  Widget build(BuildContext context) {
    final utils = Utils(context);
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Image.asset("assets/images/profile/profilei.png"),
            Padding(
              padding: const EdgeInsets.only(left: 10, right: 10),
              child: Column(
                children: [
                  SizedBox(
                    height: utils.height(context, 0.02),
                  ),
                  customText(
                    context: context,
                    text: "Student Detail",
                    fontSize: 25,
                    fontWeight: FontWeight.w600,
                  ),
                  SizedBox(
                    height: utils.height(context, 0.02),
                  ),
                  customTextFormFeild(
                      context: context, labletext: "first name"),
                  SizedBox(
                    height: utils.height(context, 0.01),
                  ),
                  customTextFormFeild(
                      context: context, labletext: "middle name"),
                  SizedBox(
                    height: utils.height(context, 0.01),
                  ),
                  customTextFormFeild(context: context, labletext: "last name"),
                  SizedBox(
                    height: utils.height(context, 0.01),
                  ),
                  customTextFormFeild(
                      context: context, labletext: "class name"),
                  SizedBox(
                    height: utils.height(context, 0.01),
                  ),
                  customTextFormFeild(context: context, labletext: "roll no"),
                  SizedBox(
                    height: utils.height(context, 0.01),
                  ),
                  customTextFormFeild(context: context, labletext: "section"),
                  SizedBox(
                    height: utils.height(context, 0.05),
                  ),
                  custombutton(context, 'Submit'),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
