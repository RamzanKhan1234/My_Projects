import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:oddoc/cubit/cardselections/cardcubit_cubit.dart';
import 'package:oddoc/custom_widgets/ProFileContant/probutton.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';

TextEditingController controller1 = TextEditingController();
TextEditingController controller2 = TextEditingController();
TextEditingController controller3 = TextEditingController();
TextEditingController controller4 = TextEditingController();

class CustomBottomSheetsII extends StatefulWidget {
  const CustomBottomSheetsII({super.key});

  @override
  State<CustomBottomSheetsII> createState() => _CustomBottomSheetsIIState();
}

class _CustomBottomSheetsIIState extends State<CustomBottomSheetsII> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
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
                    SizedBox(
                      width: double.infinity,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            height: 1,
                            width: 1,
                            color: Colors.transparent,
                          ),
                          const Column(
                            children: [
                              OdDocText(
                                text: "Verify your Sponsored",
                                fontsize: 16,
                                fontfamily: "Poppins",
                                fontweight: FontWeight.w500,
                                clrtxt: Color(0xff333333),
                              ),
                              OdDocText(
                                text: "Please enter 4 digit pin to proceed",
                                fontsize: 12,
                                fontfamily: "Poppins",
                                fontweight: FontWeight.w400,
                                clrtxt: Color(0xff4D4D4D),
                              ),
                            ],
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.pop(context);
                            },
                            child: Image.asset(
                              "Assets/images/bottomsheet/bottomsheetcros.png",
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.03,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Card(
                          elevation: 0.5,
                          child: SizedBox(
                            height: MediaQuery.sizeOf(context).height * 0.08,
                            width: MediaQuery.sizeOf(context).width * 0.2,
                            // color: Colors.amber,
                            child: Center(
                                child: TextFormField(
                              style: const TextStyle(color: Colors.black),
                              controller: controller1,
                            )),
                          ),
                        ),
                        Card(
                          elevation: 0.5,
                          child: SizedBox(
                            height: MediaQuery.sizeOf(context).height * 0.08,
                            width: MediaQuery.sizeOf(context).width * 0.2,
                            // color: Colors.amber,
                            child: Center(
                                child: TextFormField(
                              style: const TextStyle(color: Colors.black),
                              controller: controller2,
                            )),
                          ),
                        ),
                        Card(
                          elevation: 0.5,
                          child: SizedBox(
                            height: MediaQuery.sizeOf(context).height * 0.08,
                            width: MediaQuery.sizeOf(context).width * 0.2,
                            // color: Colors.amber,
                            child: Center(
                                child: TextFormField(
                              style: const TextStyle(color: Colors.black),
                              controller: controller3,
                            )),
                          ),
                        ),
                        Card(
                          elevation: 0.5,
                          child: SizedBox(
                            height: MediaQuery.sizeOf(context).height * 0.08,
                            width: MediaQuery.sizeOf(context).width * 0.2,
                            // color: Colors.amber,
                            child: Center(
                                child: TextFormField(
                              style: const TextStyle(color: Colors.black),
                              controller: controller4,
                            )),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.03,
                    ),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        OdDocText(
                          text: "Didn’t get a code?",
                          fontsize: 12,
                          fontfamily: "Poppins",
                          fontweight: FontWeight.w400,
                          clrtxt: Color(0xff4D4D4D),
                        ),
                        OdDocText(
                          text: "Click to resend",
                          fontsize: 12,
                          fontfamily: "Poppins",
                          fontweight: FontWeight.w500,
                          clrtxt: Color(0xff4D4D4D),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.1,
                    ),
                    BlocBuilder<CardcubitCubit, CardcubitState>(
                      builder: (context, state) {
                        if (state is CardcubitLoading) {
                          return const CircularProgressIndicator();
                        } else if (state is CardcubitLoaded) {
                          InkWell(
                            onTap: () {
                              // customBottomSheetsii(context);
                              context
                                  .read<CardcubitCubit>()
                                  .cardSelection(context);
                            },
                            child: const ProButton(
                              text: "Continue",
                              clr: Color(0xff24B0FF),
                              clrtext: Color(0xffFFFFFF),
                            ),
                          );
                        } else if (state is CardcubitError) {
                          return const ProButton(
                            text: "Techniqal Error",
                            clr: Color(0xff24B0FF),
                            clrtext: Color(0xffFFFFFF),
                          );
                        }
                        return InkWell(
                          onTap: () {
                            context
                                .read<CardcubitCubit>()
                                .verifycardotp(context);
                            // customBottomSheetsiii(context);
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
          ],
        ),
      ),
    );
  }
}

// void customBottomSheetsii(BuildContext context) {
//   showModalBottomSheet(
//       context: context,
//       builder: (BuildContext mcontext) {
//         return Scaffold(
//           body: Container(
//             height: MediaQuery.sizeOf(context).height * 0.5,
//             width: double.infinity,
//             decoration: const BoxDecoration(
//               color: Color(0xffFFFFFF),
//               borderRadius: BorderRadius.only(
//                   topLeft: Radius.circular(16.0),
//                   topRight: Radius.circular(16.0)),
//             ),
//             child: Padding(
//               padding: const EdgeInsets.only(top: 25, left: 20, right: 20),
//               child: Column(
//                 children: [
//                   SizedBox(
//                     width: double.infinity,
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Container(
//                           height: 1,
//                           width: 1,
//                           color: Colors.transparent,
//                         ),
//                         const Column(
//                           children: [
//                             OdDocText(
//                               text: "Verify your Sponsored",
//                               fontsize: 16,
//                               fontfamily: "Poppins",
//                               fontweight: FontWeight.w500,
//                               clrtxt: Color(0xff333333),
//                             ),
//                             OdDocText(
//                               text: "Please enter 4 digit pin to proceed",
//                               fontsize: 12,
//                               fontfamily: "Poppins",
//                               fontweight: FontWeight.w400,
//                               clrtxt: Color(0xff4D4D4D),
//                             ),
//                           ],
//                         ),
//                         GestureDetector(
//                           onTap: () {
//                             Navigator.pop(context);
//                           },
//                           child: Image.asset(
//                             "Assets/images/bottomsheet/bottomsheetcros.png",
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   SizedBox(
//                     height: MediaQuery.sizeOf(context).height * 0.03,
//                   ),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Card(
//                         elevation: 0.5,
//                         child: SizedBox(
//                           height: MediaQuery.sizeOf(context).height * 0.08,
//                           width: MediaQuery.sizeOf(context).width * 0.2,
//                           // color: Colors.amber,
//                           child: Center(
//                               child: TextFormField(
//                             style: const TextStyle(color: Colors.black),
//                             controller: controller1,
//                           )),
//                         ),
//                       ),
//                       Card(
//                         elevation: 0.5,
//                         child: SizedBox(
//                           height: MediaQuery.sizeOf(context).height * 0.08,
//                           width: MediaQuery.sizeOf(context).width * 0.2,
//                           // color: Colors.amber,
//                           child: Center(
//                               child: TextFormField(
//                             style: const TextStyle(color: Colors.black),
//                             controller: controller2,
//                           )),
//                         ),
//                       ),
//                       Card(
//                         elevation: 0.5,
//                         child: SizedBox(
//                           height: MediaQuery.sizeOf(context).height * 0.08,
//                           width: MediaQuery.sizeOf(context).width * 0.2,
//                           // color: Colors.amber,
//                           child: Center(
//                               child: TextFormField(
//                             style: const TextStyle(color: Colors.black),
//                             controller: controller3,
//                           )),
//                         ),
//                       ),
//                       Card(
//                         elevation: 0.5,
//                         child: SizedBox(
//                           height: MediaQuery.sizeOf(context).height * 0.08,
//                           width: MediaQuery.sizeOf(context).width * 0.2,
//                           // color: Colors.amber,
//                           child: Center(
//                               child: TextFormField(
//                             style: const TextStyle(color: Colors.black),
//                             controller: controller4,
//                           )),
//                         ),
//                       ),
//                     ],
//                   ),
//                   SizedBox(
//                     height: MediaQuery.sizeOf(context).height * 0.03,
//                   ),
//                   const Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       OdDocText(
//                         text: "Didn’t get a code?",
//                         fontsize: 12,
//                         fontfamily: "Poppins",
//                         fontweight: FontWeight.w400,
//                         clrtxt: Color(0xff4D4D4D),
//                       ),
//                       OdDocText(
//                         text: "Click to resend",
//                         fontsize: 12,
//                         fontfamily: "Poppins",
//                         fontweight: FontWeight.w500,
//                         clrtxt: Color(0xff4D4D4D),
//                       ),
//                     ],
//                   ),
//                   SizedBox(
//                     height: MediaQuery.sizeOf(context).height * 0.1,
//                   ),
//                   BlocBuilder<CardcubitCubit, CardcubitState>(
//                     builder: (context, state) {
//                       if (state is CardcubitLoading) {
//                         return const CircularProgressIndicator();
//                       } else if (state is CardcubitLoaded) {
//                         InkWell(
//                           onTap: () {
//                             customBottomSheetsii(context);
//                             // context.read<CardcubitCubit>().cardSelection(context);
//                           },
//                           child: const ProButton(
//                             text: "Continue",
//                             clr: Color(0xff24B0FF),
//                             clrtext: Color(0xffFFFFFF),
//                           ),
//                         );
//                       } else if (state is CardcubitError) {
//                         return const ProButton(
//                           text: "Techniqal Error",
//                           clr: Color(0xff24B0FF),
//                           clrtext: Color(0xffFFFFFF),
//                         );
//                       }
//                       return InkWell(
//                         onTap: () {
//                           context.read<CardcubitCubit>().verifycardotp(context);
//                           customBottomSheetsiii(context);
//                         },
//                         child: const ProButton(
//                           text: "Continue",
//                           clr: Color(0xff24B0FF),
//                           clrtext: Color(0xffFFFFFF),
//                         ),
//                       );
//                     },
//                   )
//                 ],
//               ),
//             ),
//           ),
//         );
//       });
// }
