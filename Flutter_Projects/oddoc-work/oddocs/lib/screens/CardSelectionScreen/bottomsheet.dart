// ignore_for_file: prefer_const_constructors, avoid_unnecessary_containers

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:oddoc/cubit/cardselections/cardcubit_cubit.dart';
import 'package:oddoc/cubit/suponsered/suposered_cubit.dart';
import 'package:oddoc/cubit/suponsered/suposered_state.dart';
import 'package:oddoc/custom_widgets/Constant/constant.dart';
import 'package:oddoc/custom_widgets/ProFileContant/probutton.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';

class CustomBottomSheets extends StatefulWidget {
  const CustomBottomSheets({super.key});

  @override
  State<CustomBottomSheets> createState() => _CustomBottomSheetsState();
}

class _CustomBottomSheetsState extends State<CustomBottomSheets> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.5,
      child: Builder(
        builder: (context) => Container(
          color: Colors.black,
          height: MediaQuery.sizeOf(context).height * 0.5,
          width: MediaQuery.sizeOf(context).width,
          child: Container(
            height: MediaQuery.sizeOf(context).height * 0.5,
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color(0xffFFFFFF),
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(16.0),
                  topRight: Radius.circular(16.0)),
            ),
            child: Padding(
              padding: const EdgeInsets.only(top: 25, left: 20, right: 20),
              child: Column(
                children: [
                  Row(
                    children: [
                      const OdDocText(
                        text: "Choose payment method",
                        fontsize: 14,
                        fontfamily: "Poppins",
                        fontweight: FontWeight.w500,
                        clrtxt: Color(0xff333333),
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Image.asset(
                          "Assets/images/bottomsheet/bottomsheetcros.png",
                        ),
                      ),
                      SizedBox(
                        width: MediaQuery.sizeOf(context).width * 0.025,
                      ),
                    ],
                  ),
                  SizedBox(height: MediaQuery.sizeOf(context).height * 0.02),
                  Container(
                    decoration: const BoxDecoration(
                      color: Color(0xffEBF7FF),
                    ),
                    child: Row(
                      children: [
                        SizedBox(
                          width: MediaQuery.sizeOf(context).width * 0.04,
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: const [
                      OdDocText(
                        textAlign: TextAlign.left,
                        text: "Your Wallet:",
                        fontsize: 12,
                        fontfamily: "Poppins",
                        fontweight: FontWeight.w500,
                        clrtxt: Color(0xff333333),
                      ),
                      Spacer(),
                    ],
                  ),
                  SizedBox(
                    height: MediaQuery.sizeOf(context).height * 0.01,
                  ),
                  Container(
                    height: MediaQuery.sizeOf(context).height * 0.047,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Color(0xff24B0FF),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Container(
                      margin: EdgeInsets.only(left: 10, right: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        // crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset(
                              "Assets/images/cardbottomsheetupdated/wallet.png"),
                          Constants().widthboxconstant(context, 0.01),
                          OdDocText(
                            textAlign: TextAlign.left,
                            text: "Balance: 0",
                            fontsize: 12,
                            fontfamily: "Poppins",
                            fontweight: FontWeight.w500,
                            clrtxt: Color(0xff333333),
                          ),
                          Spacer(),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: MediaQuery.sizeOf(context).height * 0.02),
                  Row(
                    children: const [
                      OdDocText(
                        textAlign: TextAlign.left,
                        text: "Sponser Wallet:",
                        fontsize: 12,
                        fontfamily: "Poppins",
                        fontweight: FontWeight.w500,
                        clrtxt: Color(0xff333333),
                      ),
                      Spacer(),
                    ],
                  ),
                  SizedBox(height: MediaQuery.sizeOf(context).height * 0.01),
                  Container(
                    height: MediaQuery.sizeOf(context).height * 0.047,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Color(0xffEBF7FF),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Container(
                      margin: EdgeInsets.only(left: 10, right: 10),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        // crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          BlocBuilder<SuposeredCubit, SuposeredState>(
                            builder: (context, state) {
                              if (state is SuponseredUserName) {
                                final suponUserName = state.username;
                                return Row(
                                  children: [
                                    Container(
                                      height: 15,
                                      width: 15,
                                      decoration: BoxDecoration(
                                          // ?color: Colors.black,
                                          shape: BoxShape.circle,
                                          image: DecorationImage(
                                              image: NetworkImage(
                                                  state.networkimg),
                                              fit: BoxFit.fill)),
                                      // child: Image.network(
                                      //   state.networkimg,
                                      //   fit: BoxFit.fill,
                                      // ),
                                    ),
                                    SizedBox(
                                      width: 4,
                                    ),
                                    OdDocText(
                                      textAlign: TextAlign.left,
                                      text: suponUserName,
                                      fontsize: 12,
                                      fontfamily: "Poppins",
                                      fontweight: FontWeight.w500,
                                      clrtxt: Color(0xff333333),
                                    ),
                                  ],
                                );
                              }
                              return Image.asset(
                                  "Assets/images/cardbottomsheetupdated/person.png");
                            },
                          ),
                          Constants().widthboxconstant(context, 0.01),
                          // BlocBuilder<SuposeredCubit, SuposeredState>(
                          //   builder: (context, state) {
                          //     if (state is SuponseredUserName) {
                          //       final suponUserName = state.username;
                          //       return OdDocText(
                          //         textAlign: TextAlign.left,
                          //         text: suponUserName,
                          //         fontsize: 12,
                          //         fontfamily: "Poppins",
                          //         fontweight: FontWeight.w500,
                          //         clrtxt: Color(0xff333333),
                          //       );
                          //     }
                          //     return OdDocText(
                          //       textAlign: TextAlign.left,
                          //       text: "not Found",
                          //       fontsize: 12,
                          //       fontfamily: "Poppins",
                          //       fontweight: FontWeight.w500,
                          //       clrtxt: Color(0xff333333),
                          //     );
                          //   },
                          // ),
                          Spacer(),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: MediaQuery.sizeOf(context).height * 0.02),
                  Container(
                    height: 1,
                    color: Colors.black,
                  ),
                  SizedBox(height: MediaQuery.sizeOf(context).height * 0.02),
                  Container(
                    height: MediaQuery.sizeOf(context).height * 0.05,
                    width: MediaQuery.sizeOf(context).width * 0.85,
                    decoration: BoxDecoration(
                        color: const Color(0xff5CFF41),
                        borderRadius: BorderRadius.circular(5)),
                    child: Row(
                      children: [
                        SizedBox(
                            width: MediaQuery.sizeOf(context).width * 0.03),
                        Container(
                          child: Image.asset(
                              "Assets/images/bottomsheet/bottomsheetvctor.png"),
                        ),
                        SizedBox(
                            width: MediaQuery.sizeOf(context).width * 0.01),
                        SizedBox(
                            width: MediaQuery.sizeOf(context).width * 0.01),
                        const Column(
                          children: [
                            Spacer(),
                            OdDocText(
                              textAlign: TextAlign.left,
                              text: "We adhere totally on the data       ",
                              fontsize: 11,
                              fontfamily: "Poppins",
                              fontweight: FontWeight.w400,
                              clrtxt: Color(0xff4C4C4C),
                            ),
                            OdDocText(
                              textAlign: TextAlign.left,
                              text: "security standards of the industry.",
                              fontsize: 11,
                              fontfamily: "Poppins",
                              fontweight: FontWeight.w400,
                              clrtxt: Color(0xff4C4C4C),
                            ),
                            Spacer(),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: MediaQuery.sizeOf(context).height * 0.02),
                  BlocBuilder<CardcubitCubit, CardcubitState>(
                    builder: (context, state) {
                      if (state is Cardcubitgenrateotploading) {
                        return CircularProgressIndicator();
                      } else if (state is Cardcubitgenrateotploaded) {
                        InkWell(
                          onTap: () {
                            context.read<CardcubitCubit>().generateotp(context);
                          },
                          child: const ProButton(
                            text: "Continue",
                            clr: Color(0xff24B0FF),
                            clrtext: Color(0xffFFFFFF),
                          ),
                        );
                      } else if (state is Cardcubitgenratotperror) {
                        return ProButton(
                          text: "Technical Error",
                          clr: Color(0xff24B0FF),
                          clrtext: Color(0xffFFFFFF),
                        );
                      }
                      return InkWell(
                        onTap: () {
                          context.read<CardcubitCubit>().generateotp(context);
                        },
                        child: const ProButton(
                          text: "Continue",
                          clr: Color(0xff24B0FF),
                          clrtext: Color(0xffFFFFFF),
                        ),
                      );
                    },
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    ));
  }
}

// customBottomSheets(BuildContext context) {
//   showModalBottomSheet(
//       context: context,
//       builder: (BuildContext mcontext) {
//         return Container(
//           height: MediaQuery.sizeOf(context).height * 0.5,
//           width: double.infinity,
//           decoration: const BoxDecoration(
//             color: Color(0xffFFFFFF),
//             borderRadius: BorderRadius.only(
//                 topLeft: Radius.circular(16.0),
//                 topRight: Radius.circular(16.0)),
//           ),
//           child: Padding(
//             padding: const EdgeInsets.only(top: 25, left: 20, right: 20),
//             child: Column(
//               children: [
//                 Row(
//                   children: [
//                     const OdDocText(
//                       text: "Choose payment method",
//                       fontsize: 14,
//                       fontfamily: "Poppins",
//                       fontweight: FontWeight.w500,
//                       clrtxt: Color(0xff333333),
//                     ),
//                     const Spacer(),
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.pop(context);
//                       },
//                       child: Image.asset(
//                         "Assets/images/bottomsheet/bottomsheetcros.png",
//                       ),
//                     ),
//                     SizedBox(
//                       width: MediaQuery.sizeOf(context).width * 0.025,
//                     ),
//                   ],
//                 ),
//                 SizedBox(height: MediaQuery.sizeOf(context).height * 0.02),
//                 Container(
//                   decoration: const BoxDecoration(
//                     color: Color(0xffEBF7FF),
//                   ),
//                   child: Row(
//                     children: [
//                       SizedBox(
//                         width: MediaQuery.sizeOf(context).width * 0.04,
//                       ),
//                     ],
//                   ),
//                 ),
//                 Row(
//                   children: const [
//                     OdDocText(
//                       textAlign: TextAlign.left,
//                       text: "Your Wallet:",
//                       fontsize: 12,
//                       fontfamily: "Poppins",
//                       fontweight: FontWeight.w500,
//                       clrtxt: Color(0xff333333),
//                     ),
//                     Spacer(),
//                   ],
//                 ),
//                 SizedBox(
//                   height: MediaQuery.sizeOf(context).height * 0.01,
//                 ),
//                 Container(
//                   height: MediaQuery.sizeOf(context).height * 0.047,
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     color: Color(0xff24B0FF),
//                     borderRadius: BorderRadius.circular(5),
//                   ),
//                   child: Container(
//                     margin: EdgeInsets.only(left: 10, right: 10),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       // crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Image.asset(
//                             "Assets/images/cardbottomsheetupdated/wallet.png"),
//                         Constants().widthboxconstant(context, 0.01),
//                         OdDocText(
//                           textAlign: TextAlign.left,
//                           text: "Balance: 0",
//                           fontsize: 12,
//                           fontfamily: "Poppins",
//                           fontweight: FontWeight.w500,
//                           clrtxt: Color(0xff333333),
//                         ),
//                         Spacer(),
//                       ],
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: MediaQuery.sizeOf(context).height * 0.02),
//                 Row(
//                   children: const [
//                     OdDocText(
//                       textAlign: TextAlign.left,
//                       text: "other Wallet:",
//                       fontsize: 12,
//                       fontfamily: "Poppins",
//                       fontweight: FontWeight.w500,
//                       clrtxt: Color(0xff333333),
//                     ),
//                     Spacer(),
//                   ],
//                 ),
//                 SizedBox(height: MediaQuery.sizeOf(context).height * 0.01),
//                 Container(
//                   height: MediaQuery.sizeOf(context).height * 0.047,
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     color: Color(0xffEBF7FF),
//                     borderRadius: BorderRadius.circular(5),
//                   ),
//                   child: Container(
//                     margin: EdgeInsets.only(left: 10, right: 10),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       // crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Image.asset(
//                             "Assets/images/cardbottomsheetupdated/person.png"),
//                         Constants().widthboxconstant(context, 0.01),
//                         OdDocText(
//                           textAlign: TextAlign.left,
//                           text: "@adnan.dogar",
//                           fontsize: 12,
//                           fontfamily: "Poppins",
//                           fontweight: FontWeight.w500,
//                           clrtxt: Color(0xff333333),
//                         ),
//                         Spacer(),
//                       ],
//                     ),
//                   ),
//                 ),
//                 SizedBox(height: MediaQuery.sizeOf(context).height * 0.02),
//                 Container(
//                   height: 1,
//                   color: Colors.black,
//                 ),
//                 SizedBox(height: MediaQuery.sizeOf(context).height * 0.02),
//                 Container(
//                   height: MediaQuery.sizeOf(context).height * 0.05,
//                   width: MediaQuery.sizeOf(context).width * 0.85,
//                   decoration: BoxDecoration(
//                       color: const Color(0xff5CFF41),
//                       borderRadius: BorderRadius.circular(5)),
//                   child: Row(
//                     children: [
//                       SizedBox(width: MediaQuery.sizeOf(context).width * 0.03),
//                       Container(
//                         child: Image.asset(
//                             "Assets/images/bottomsheet/bottomsheetvctor.png"),
//                       ),
//                       SizedBox(width: MediaQuery.sizeOf(context).width * 0.01),
//                       SizedBox(width: MediaQuery.sizeOf(context).width * 0.01),
//                       const Column(
//                         children: [
//                           Spacer(),
//                           OdDocText(
//                             textAlign: TextAlign.left,
//                             text: "We adhere totally on the data       ",
//                             fontsize: 11,
//                             fontfamily: "Poppins",
//                             fontweight: FontWeight.w400,
//                             clrtxt: Color(0xff4C4C4C),
//                           ),
//                           OdDocText(
//                             textAlign: TextAlign.left,
//                             text: "security standards of the industry.",
//                             fontsize: 11,
//                             fontfamily: "Poppins",
//                             fontweight: FontWeight.w400,
//                             clrtxt: Color(0xff4C4C4C),
//                           ),
//                           Spacer(),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(height: MediaQuery.sizeOf(context).height * 0.02),
//                 BlocBuilder<CardcubitCubit, CardcubitState>(
//                   builder: (context, state) {
//                     if (state is Cardcubitgenrateotploading) {
//                       return CircularProgressIndicator();
//                     } else if (state is Cardcubitgenrateotploaded) {
//                       InkWell(
//                         onTap: () {
//                           customBottomSheetsii(context);
//                           // context.read<CardcubitCubit>().cardSelection(context);
//                         },
//                         child: const ProButton(
//                           text: "Continue",
//                           clr: Color(0xff24B0FF),
//                           clrtext: Color(0xffFFFFFF),
//                         ),
//                       );
//                     } else if (state is Cardcubitgenratotperror) {
//                       return ProButton(
//                         text: "Techniqal Error",
//                         clr: Color(0xff24B0FF),
//                         clrtext: Color(0xffFFFFFF),
//                       );
//                     }
//                     return InkWell(
//                       onTap: () {
//                         context.read<CardcubitCubit>().generateotp(context);
//                         customBottomSheetsii(context);
//                       },
//                       child: const ProButton(
//                         text: "Continue",
//                         clr: Color(0xff24B0FF),
//                         clrtext: Color(0xffFFFFFF),
//                       ),
//                     );
//                   },
//                 )
//               ],
//             ),
//           ),
//         );
//       });
// }
