// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:oddoc/cubit/cardselections/cardcubit_cubit.dart';
import 'package:oddoc/custom_widgets/ProFileContant/probutton.dart';
import 'package:oddoc/custom_widgets/ProFileContant/profileheading.dart';
import 'package:oddoc/custom_widgets/ProFileContant/protext.dart';
import 'package:oddoc/custom_widgets/ProFileContant/protxtbtn.dart';
import 'package:oddoc/custom_widgets/arrowbtn.dart';
import 'package:oddoc/custom_widgets/bottmsheetcontant.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';
import 'package:oddoc/screens/CardSelectionScreen/bottomsheet.dart';
import 'package:oddoc/screens/CardSelectionScreen/bottomsheetii.dart';
import 'package:oddoc/screens/CardSelectionScreen/bottomsheetiii.dart';
import 'package:oddoc/screens/CardSelectionScreen/bottomsheetiv.dart';
import 'package:oddoc/screens/CardSelectionScreen/cardselectionscreen2.dart';
import 'package:oddoc/screens/CardSelectionScreen/cardselectionscreen3.dart';
import 'package:oddoc/screens/DocVarification/profilescreen10.dart';

// class CardSelectionScreen1 extends StatefulWidget {
//   const CardSelectionScreen1({super.key});

//   @override
//   State<CardSelectionScreen1> createState() => _CardSelectionScreen1State();
// }

// class _CardSelectionScreen1State extends State<CardSelectionScreen1> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: SingleChildScrollView(
//           child: Column(
//             children: [
//               CircileBtn(
//                 onpress: () {
//                   Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                           builder: (_) => const ProFileScreen10()));
//                 },
//               ),
//               LinearProgressIndicator(
//                 value: 0.1,
//                 minHeight: MediaQuery.sizeOf(context).height * 0.008,
//                 color: const Color(0xff24B0FF),
//                 // valueColor: Colors.deepPurple,
//               ),
//               Padding(
//                 padding: const EdgeInsets.only(left: 10, right: 10),
//                 child: Column(
//                   children: [
//                     const SizedBox(
//                       height: 30,
//                     ),
//                     const Align(
//                       alignment: Alignment.bottomLeft,
//                       child: ProHeadings(
//                         text: "Choose a card",
//                       ),
//                     ),
//                     const SizedBox(
//                       height: 20,
//                     ),
//                     const Align(
//                       alignment: Alignment.bottomLeft,
//                       child: ProText(
//                         text: "Elevate Your Health with Our Membership Cards.",
//                       ),
//                     ),
//                     SizedBox(
//                       height: MediaQuery.sizeOf(context).height * 0.03,
//                     ),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: [
//                         Column(
//                           children: [
//                             Image.asset("Assets/images/Polygon 3.png"),
//                           ],
//                         ),
//                         Column(
//                           children: [
//                             Image.asset("Assets/images/title of the card.png"),
//                             Image.asset("Assets/images/Silver.png"),
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//                                 Image.asset("Assets/images/Group 39902.png"),
//                                 Image.asset("Assets/images/Group 39901.png"),
//                                 Image.asset(
//                                   "Assets/images/Group 39903.png",
//                                 ),
//                               ],
//                             )
//                           ],
//                         ),
//                         Column(
//                           children: [
//                             Image.asset(
//                               "Assets/images/Polygon 2.png",
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                     SizedBox(
//                       height: MediaQuery.sizeOf(context).height * 0.03,
//                     ),
//                     Column(
//                       children: [
//                         Row(
//                           // mainAxisAlignment: MainAxisAlignment.start,
//                           children: [
//                             const Icon(
//                               Icons.circle,
//                               size: 10,
//                             ),
//                             SizedBox(
//                               width: MediaQuery.sizeOf(context).width * 0.03,
//                             ),
//                             const OdDocText(
//                               text:
//                                   "Cost-effective option for users on a budget.",
//                               fontweight: FontWeight.w500,
//                               fontsize: 12,
//                               clrtxt: Color(0xff000000),
//                             ),
//                           ],
//                         ),
//                         SizedBox(
//                           height: MediaQuery.sizeOf(context).height * 0.01,
//                         ),
//                         Row(
//                           children: [
//                             const Icon(
//                               Icons.circle,
//                               size: 10,
//                             ),
//                             SizedBox(
//                               width: MediaQuery.sizeOf(context).width * 0.03,
//                             ),
//                             SizedBox(
//                               width: MediaQuery.sizeOf(context).width * 0.8,
//                               child: const OdDocText(
//                                 text:
//                                     "Earn moderate referral points when someone joins through your referral link",
//                                 fontweight: FontWeight.w500,
//                                 fontsize: 12,
//                                 clrtxt: Color(0xff000000),
//                               ),
//                             ),
//                           ],
//                         ),
//                         SizedBox(
//                           height: MediaQuery.sizeOf(context).height * 0.01,
//                         ),
//                         Row(
//                           children: [
//                             const Icon(
//                               Icons.circle,
//                               size: 10,
//                             ),
//                             SizedBox(
//                               width: MediaQuery.sizeOf(context).width * 0.03,
//                             ),
//                             SizedBox(
//                               width: MediaQuery.sizeOf(context).width * 0.8,
//                               child: const OdDocText(
//                                 text:
//                                     "Receive timely reminders for upcoming doctor appointments.",
//                                 fontweight: FontWeight.w500,
//                                 fontsize: 12,
//                                 clrtxt: Color(0xff000000),
//                               ),
//                             ),
//                           ],
//                         ),
//                         SizedBox(
//                           height: MediaQuery.sizeOf(context).height * 0.01,
//                         ),
//                         Row(
//                           children: [
//                             const Icon(
//                               Icons.circle,
//                               size: 10,
//                             ),
//                             SizedBox(
//                               width: MediaQuery.sizeOf(context).width * 0.03,
//                             ),
//                             SizedBox(
//                               width: MediaQuery.sizeOf(context).width * 0.8,
//                               child: const OdDocText(
//                                 text:
//                                     "Exclusive access to health tips and articles for better well-being.",
//                                 fontweight: FontWeight.w500,
//                                 fontsize: 12,
//                                 clrtxt: Color(0xff000000),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                     SizedBox(
//                       height: MediaQuery.sizeOf(context).height * 0.03,
//                     ),
//                     InkWell(
//                       onTap: () {
//                         customBottomSheet(context);
//                       },
//                       child: const ProButton(
//                         text: "Select card",
//                         clr: Color(0xff8F8F8F),
//                         clrtext: Color(0xffFFFFFF),
//                       ),
//                     ),
//                     SizedBox(
//                       height: MediaQuery.sizeOf(context).height * 0.01,
//                     ),
//                     ProTxtBtn(
//                       onpress: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => const CardSelectionScreen2(),
//                           ),
//                         );
//                       },

//                       // onpress: () {
//                       //   customBottomSheet(context);
//                       // },
//                       text: "Skip",
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

class CardSelectionScreen1 extends StatefulWidget {
  const CardSelectionScreen1({super.key});

  @override
  State<CardSelectionScreen1> createState() => _CardSelectionScreen1State();
}

class _CardSelectionScreen1State extends State<CardSelectionScreen1> {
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
                        const Column(
                          children: [],
                        ),
                        Column(
                          children: [
                            Image.asset(
                                "Assets/images/cardupdated/silverii.png"),
                            Image.asset(
                                "Assets/images/cardupdated/silveri.png"),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Image.asset("Assets/images/Group 39902.png"),
                                Image.asset("Assets/images/Group 39901.png"),
                                Image.asset(
                                  "Assets/images/Group 39903.png",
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
                                        const CardSelectionScreen2(),
                                  ),
                                );
                              },
                              child: Image.asset(
                                "Assets/images/Polygon 2.png",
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
                            const Icon(
                              Icons.circle,
                              size: 10,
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
                            const Icon(
                              Icons.circle,
                              size: 10,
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
                            const Icon(
                              Icons.circle,
                              size: 10,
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
                            const Icon(
                              Icons.circle,
                              size: 10,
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
                                  .selectsilvercard("1");
                              context
                                  .read<CardcubitCubit>()
                                  .cardSelection(context);
                            },
                            child: const ProButton(
                              text: "Select card",
                              clr: Color(0xff8F8F8F),
                              clrtext: Color(0xffFFFFFF),
                            ),
                          );
                        } else if (state is CardcubitError) {
                          return InkWell(
                            onTap: () {
                              context
                                  .read<CardcubitCubit>()
                                  .selectsilvercard("1");
                              context
                                  .read<CardcubitCubit>()
                                  .cardSelection(context);
                            },
                            child: const ProButton(
                              text: "Technical Error",
                              clr: Color(0xff8F8F8F),
                              clrtext: Color(0xffFFFFFF),
                            ),
                          );
                        }
                        return InkWell(
                          onTap: () {
                            // showModalBottomSheet(
                            //   context: context,
                            //   builder: (BuildContext context) {
                            //     return Container(
                            //         height:
                            //             MediaQuery.sizeOf(context).height * 0.5,
                            //         child: const CustomBottomSheets());
                            //   },
                            // );
                            context
                                .read<CardcubitCubit>()
                                .selectsilvercard("1");
                            context
                                .read<CardcubitCubit>()
                                .cardSelection(context);
                          },
                          child: const ProButton(
                            text: "Select card",
                            clr: Color(0xff8F8F8F),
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
                    //     // context.read<CardcubitCubit>().cardSelection();
                    //     Navigator.push(
                    //       context,
                    //       MaterialPageRoute(
                    //         builder: (_) => const CardSelectionScreen2(),
                    //       ),
                    //     );
                    //   },
                    //   // onpress: () {
                    //   //   customBottomSheet(context);
                    //   // },
                    //   text: "Skip",
                    // ),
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
