// ignore_for_file: prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:oddoc/custom_widgets/Constant/constant.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';
import 'package:oddoc/custom_widgets/oddoc_text_worksans.dart';

class OnBoardScreen2 extends StatefulWidget {
  const OnBoardScreen2({super.key});

  @override
  State<OnBoardScreen2> createState() => _OnBoardScreen2State();
}

class _OnBoardScreen2State extends State<OnBoardScreen2> {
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
                decoration: const BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage(
                        "Assets/images/onboardupdated/onboardI.png",
                      ),
                      fit: BoxFit.fill),
                ),
              ),
              Column(
                children: [
                  Constants().heightboxconstant(context, 0.1),
                  const OddocTextWorkSan(
                    text: "Welcome!",
                    fontweight: FontWeight.w600,
                    fontsize: 28,
                    fontfamily: 'Work Sans',
                    clrtxt: Color(0xFF24B0FF),
                    textAlign: TextAlign.center,
                  ),
                  Constants().heightboxconstant(context, 0.01),
                  const OdDocText(
                    text:
                        "OdDoc: Where Caring Meets Convenience, Your Health, Our Priority!",
                    fontweight: FontWeight.w400,
                    fontsize: 13,
                    fontfamily: 'Work Sans',
                    clrtxt: Color(0xFFA1A1A1),
                    textAlign: TextAlign.center,
                  )
                ],
              ),
              // ignore: prefer_const_constructors
              Column(
                children: [
                  // Padding(
                  //   padding: const EdgeInsets.only(left: 30, right: 30),
                  //   child: InkWell(
                  //     onTap: () {
                  //       Navigator.push(
                  //           context,
                  //           MaterialPageRoute(
                  //               builder: (_) => const OnBoardScreen3()));
                  //     },
                  //     child: Card(
                  //       elevation: 5,
                  //       child: Container(
                  //         height: 50,
                  //         width: double.infinity,
                  //         decoration: BoxDecoration(
                  //           color: const Color(0xFF24B0FF),
                  //           borderRadius: BorderRadius.circular(3),
                  //         ),
                  //         child: const Center(
                  //           child: OdDocText(
                  //             text: "Continue",
                  //             fontweight: FontWeight.w500,
                  //             fontfamily: 'Poppins',
                  //             fontsize: 20,
                  //             clrtxt: Color(0xffFFFFFF),
                  //           ),
                  //         ),
                  //       ),
                  //     ),
                  //   ),
                  // ),
                  Constants().heightboxconstant(context, 0.18),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.circle,
                        size: 12,
                        color: Color(0xff24B0FF),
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
                        color: Color(0xffA1A1A1),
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
