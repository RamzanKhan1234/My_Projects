import 'package:flutter/material.dart';
import 'package:theknowledge/customwidget/custombutton.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/customwidget/customtextformfeild.dart';
import 'package:theknowledge/utills/utills.dart';

class ProfileII extends StatelessWidget {
  const ProfileII({super.key});

  @override
  Widget build(BuildContext context) {
    final utils = Utils(context);
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Image.asset("assets/images/profile/profileii.png"),
              Padding(
                padding: const EdgeInsets.only(left: 10, right: 10),
                child: Column(
                  children: [
                    SizedBox(
                      height: utils.height(context, 0.02),
                    ),
                    customText(
                      context: context,
                      text: "Gardian Detail",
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
                    customTextFormFeild(
                        context: context, labletext: "last name"),
                    SizedBox(
                      height: utils.height(context, 0.01),
                    ),
                    customTextFormFeild(
                        context: context, labletext: "Address1"),
                    SizedBox(
                      height: utils.height(context, 0.01),
                    ),
                    customTextFormFeild(
                        context: context, labletext: "Address2"),
                    SizedBox(
                      height: utils.height(context, 0.01),
                    ),
                    customTextFormFeild(
                        context: context, labletext: "occupation"),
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
                      height: utils.height(context, 0.05),
                    ),
                    custombutton(context, 'Submit'),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
} 
