// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:oddoc/custom_widgets/Constant/constant.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';
import 'package:oddoc/custom_widgets/oddoc_text_worksans.dart';
import 'package:oddoc/screens/Login&SignUpScreens/loginscreenv2.dart';

class OnBoardScreen4 extends StatelessWidget {
  const OnBoardScreen4({super.key});

// Earn Points
// Earn as You Engage: Points for Progress, Rewards for Every Interaction with OdDoc!

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height,
          width: MediaQuery.sizeOf(context).width,
          child: Column(
            children: [
              Container(
                height: MediaQuery.sizeOf(context).height * 0.4,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0xff24B0FF),
                  image: DecorationImage(
                      image: AssetImage(
                        "Assets/images/onboardupdated/onboardIII.png",
                      ),
                      fit: BoxFit.fill),
                ),
              ),
              Column(
                children: [
                  Constants().heightboxconstant(context, 0.1),
                  OddocTextWorkSan(
                    text: "Earn Points",
                    fontweight: FontWeight.w600,
                    fontsize: 28,
                    fontfamily: 'Work Sans',
                    clrtxt: Color(0xFF24B0FF),
                    textAlign: TextAlign.center,
                  ),
                  Constants().heightboxconstant(context, 0.01),
                  OdDocText(
                    text:
                        "Earn as You Engage: Points for Progress, Rewards for Every Interaction with OdDoc",
                    fontweight: FontWeight.w400,
                    fontsize: 13,
                    fontfamily: 'Work Sans',
                    clrtxt: Color(0xFFA1A1A1),
                    textAlign: TextAlign.center,
                  )
                ],
              ),
              Constants().heightboxconstant(context, 0.05),
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 30, right: 30),
                    child: InkWell(
                      onTap: () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (_) => LoginScreenV2()));
                      },
                      child: Card(
                        elevation: 5,
                        child: Container(
                          height: 50,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: const Color(0xFF24B0FF),
                            borderRadius: BorderRadius.circular(3),
                          ),
                          child: const Center(
                            child: OdDocText(
                              text: "Get Started",
                              fontweight: FontWeight.w500,
                              fontfamily: 'Poppins',
                              fontsize: 20,
                              clrtxt: Color(0xffFFFFFF),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Constants().heightboxconstant(context, 0.05),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.circle,
                        size: 12,
                        color: Color(0xffA1A1A1),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Icon(
                        Icons.circle,
                        size: 12,
                        color: Color(0xffA1A1A1),
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Icon(
                        Icons.circle,
                        size: 12,
                        color: Color(0xff24B0FF),
                      ),
                    ],
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
