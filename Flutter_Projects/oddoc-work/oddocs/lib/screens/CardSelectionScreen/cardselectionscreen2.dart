// ignore_for_file: avoid_unnecessary_containers

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:oddoc/cubit/cardselections/cardcubit_cubit.dart';
import 'package:oddoc/custom_widgets/ProFileContant/probutton.dart';
import 'package:oddoc/custom_widgets/ProFileContant/profileheading.dart';
import 'package:oddoc/custom_widgets/ProFileContant/protext.dart';
import 'package:oddoc/custom_widgets/arrowbtn.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';
import 'package:oddoc/screens/CardSelectionScreen/bottomsheet.dart';
import 'package:oddoc/screens/CardSelectionScreen/cardselectionscreen3.dart';

class CardSelectionScreen2 extends StatelessWidget {
  const CardSelectionScreen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              CircileBtn(
                onpress: () {
                  Navigator.pop(context);
                  // Navigator.pushNamed(context, '/second');
                  //  Navigator.popAndPushNamed(context, ProFileScreen10())
                },
              ),
              LinearProgressIndicator(
                value: 0.1,
                minHeight: MediaQuery.sizeOf(context).height * 0.008,
                color: const Color(0xff24B0FF),
                // valueColor: Colors.deepPurple,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10, right: 10),
                child: Column(
                  children: [
                    const SizedBox(
                      height: 30,
                    ),
                    const Align(
                      alignment: Alignment.bottomLeft,
                      child: ProHeadings(
                        text: "Choose a card",
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    const Align(
                      alignment: Alignment.bottomLeft,
                      child: ProText(
                        text: "Elevate Your Health with Our Membership Cards.",
                      ),
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.03,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(
                          children: [
                            InkWell(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: Image.asset("Assets/images/Gold6.png"),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Container(
                              child: Image.asset(
                                  "Assets/images/cardupdated/goldii.png"),
                              // child: Image.asset("Assets/images/Gold7.png"),
                            ),
                            Container(
                              child: Image.asset(
                                  "Assets/images/cardupdated/goldi.png"),
                              // child: Image.asset("Assets/images/Gold.png"),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  child: Image.asset("Assets/images/Gold2.png"),
                                ),
                                Container(
                                  child: Image.asset("Assets/images/Gold3.png"),
                                ),
                                Container(
                                  child: Image.asset(
                                    "Assets/images/goldcardthirdpng.png",
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                        Column(
                          children: [
                            InkWell(
                              onTap: () {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (_) =>
                                            const CardSelectionScreen3()));
                              },
                              child: Image.asset(
                                "Assets/images/Gold5.png",
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.03,
                    ),
                    Column(
                      children: [
                        Row(
                          // mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              child: const Icon(
                                Icons.circle,
                                size: 10,
                              ),
                            ),
                            SizedBox(
                              width: MediaQuery.sizeOf(context).width * 0.03,
                            ),
                            const OdDocText(
                              text:
                                  "Cost-effective option for users on a budget.",
                              fontweight: FontWeight.w500,
                              fontsize: 12,
                              clrtxt: Color(0xff000000),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: MediaQuery.sizeOf(context).height * 0.01,
                        ),
                        Row(
                          children: [
                            Container(
                              child: const Icon(
                                Icons.circle,
                                size: 10,
                              ),
                            ),
                            SizedBox(
                              width: MediaQuery.sizeOf(context).width * 0.03,
                            ),
                            SizedBox(
                              width: MediaQuery.sizeOf(context).width * 0.8,
                              child: const OdDocText(
                                text:
                                    "Earn moderate referral points when someone joins through your referral link",
                                fontweight: FontWeight.w500,
                                fontsize: 12,
                                clrtxt: Color(0xff000000),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: MediaQuery.sizeOf(context).height * 0.01,
                        ),
                        Row(
                          children: [
                            Container(
                              child: const Icon(
                                Icons.circle,
                                size: 10,
                              ),
                            ),
                            SizedBox(
                              width: MediaQuery.sizeOf(context).width * 0.03,
                            ),
                            SizedBox(
                              width: MediaQuery.sizeOf(context).width * 0.8,
                              child: const OdDocText(
                                text:
                                    "Receive timely reminders for upcoming doctor appointments.",
                                fontweight: FontWeight.w500,
                                fontsize: 12,
                                clrtxt: Color(0xff000000),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: MediaQuery.sizeOf(context).height * 0.01,
                        ),
                        Row(
                          children: [
                            Container(
                              child: const Icon(
                                Icons.circle,
                                size: 10,
                              ),
                            ),
                            SizedBox(
                              width: MediaQuery.sizeOf(context).width * 0.03,
                            ),
                            SizedBox(
                              width: MediaQuery.sizeOf(context).width * 0.8,
                              child: const OdDocText(
                                text:
                                    "Exclusive access to health tips and articles for better well-being.",
                                fontweight: FontWeight.w500,
                                fontsize: 12,
                                clrtxt: Color(0xff000000),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.03,
                    ),
                    BlocBuilder<CardcubitCubit, CardcubitState>(
                      builder: (context, state) {
                        if (state is CardcubitLoading) {
                          return const CircularProgressIndicator();
                        } else if (state is CardcubitLoaded) {
                          return InkWell(
                            onTap: () {
                              context
                                  .read<CardcubitCubit>()
                                  .selectgoldcard('2');
                              context
                                  .read<CardcubitCubit>()
                                  .cardSelection(context);
                            },
                            child: const ProButton(
                              text: "Select card",
                              clr: Color(0xffFBA11B),
                              clrtext: Color(0xffFFFFFF),
                            ),
                          );
                        } else if (state is CardcubitError) {
                          return InkWell(
                            onTap: () {
                              // showModalBottomSheet(
                              //   context: context,
                              //   builder: (BuildContext context) {
                              //     return Container(
                              //         height:
                              //             MediaQuery.sizeOf(context).height *
                              //                 0.5,
                              //         child: const CustomBottomSheets());
                              //   },
                              // );
                              context
                                  .read<CardcubitCubit>()
                                  .selectgoldcard('2');
                              context
                                  .read<CardcubitCubit>()
                                  .cardSelection(context);
                            },
                            child: const ProButton(
                              text: "Select card",
                              clr: Color(0xffFBA11B),
                              clrtext: Color(0xffFFFFFF),
                            ),
                          );
                        }
                        return InkWell(
                          onTap: () {
                            showModalBottomSheet(
                              context: context,
                              builder: (BuildContext context) {
                                return SizedBox(
                                    height:
                                        MediaQuery.sizeOf(context).height * 0.5,
                                    child: const CustomBottomSheets());
                              },
                            );
                          },
                          child: const ProButton(
                            text: "Select card",
                            clr: Color(0xffFBA11B),
                            clrtext: Color(0xffFFFFFF),
                          ),
                        );
                      },
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.01,
                    ),
                    // ProTxtBtn(
                    //   onpress: () {
                    //     Navigator.push(
                    //         context,
                    //         MaterialPageRoute(
                    //             builder: (_) => const CardSelectionScreen3()));
                    //   },
                    //   text: "Skip",
                    // )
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
