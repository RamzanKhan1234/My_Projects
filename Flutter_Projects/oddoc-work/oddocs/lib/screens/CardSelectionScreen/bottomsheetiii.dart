import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:oddoc/cubit/cardselections/cardcubit_cubit.dart';
import 'package:oddoc/custom_widgets/ProFileContant/probutton.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';
import 'package:oddoc/screens/CardSelectionScreen/bottomsheetiv.dart';

class CustomBottomSheetsIII extends StatefulWidget {
  const CustomBottomSheetsIII({super.key});

  @override
  State<CustomBottomSheetsIII> createState() => _CustomBottomSheetsStateIII();
}

class _CustomBottomSheetsStateIII extends State<CustomBottomSheetsIII> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: MediaQuery.sizeOf(context).height * 0.5,
        width: double.infinity,
        decoration: const BoxDecoration(
          color: Color(0xffFFFFFF),
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.0), topRight: Radius.circular(16.0)),
        ),
        child: Padding(
          padding: const EdgeInsets.only(top: 25, left: 20, right: 20),
          child: Column(
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(
                    "Assets/images/cardbottomsheetupdated/bottomi.png",
                  ),
                  Image.asset(
                    "Assets/images/cardbottomsheetupdated/bottomii.png",
                  ),
                  Image.asset(
                    "Assets/images/cardbottomsheetupdated/bottomiii.png",
                  ),
                ],
              ),
              SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.03,
              ),
              const SizedBox(
                width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Column(
                      children: [
                        OdDocText(
                          text: "Failed",
                          fontsize: 24,
                          fontfamily: "Poppins",
                          fontweight: FontWeight.w500,
                          clrtxt: Color(0xffF52C2C),
                        ),
                        OdDocText(
                          text: "You sponsored doesn't have sufficient balance",
                          fontsize: 13,
                          fontfamily: "Poppins",
                          fontweight: FontWeight.w400,
                          clrtxt: Color(0xff4D4D4D),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.03,
              ),
              SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.1,
              ),
              BlocBuilder<CardcubitCubit, CardcubitState>(
                builder: (context, state) {
                  return InkWell(
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        builder: (BuildContext context) {
                          return SizedBox(
                              height: MediaQuery.sizeOf(context).height * 0.5,
                              child: const CustomBottomSheetIV());
                        },
                      );
                      // customBottomSheetsiv(context);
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
    );
  }
}


// void customBottomSheetsiii(BuildContext context) {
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
//                 Stack(
//                   alignment: Alignment.center,
//                   children: [
//                     Image.asset(
//                       "Assets/images/cardbottomsheetupdated/bottomi.png",
//                     ),
//                     Image.asset(
//                       "Assets/images/cardbottomsheetupdated/bottomii.png",
//                     ),
//                     Image.asset(
//                       "Assets/images/cardbottomsheetupdated/bottomiii.png",
//                     ),
//                   ],
//                 ),
//                 SizedBox(
//                   height: MediaQuery.sizeOf(context).height * 0.03,
//                 ),
//                 const SizedBox(
//                   width: double.infinity,
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Column(
//                         children: [
//                           OdDocText(
//                             text: "Failed",
//                             fontsize: 24,
//                             fontfamily: "Poppins",
//                             fontweight: FontWeight.w500,
//                             clrtxt: Color(0xffF52C2C),
//                           ),
//                           OdDocText(
//                             text:
//                                 "You sponsored doesn't have sufficient balance",
//                             fontsize: 13,
//                             fontfamily: "Poppins",
//                             fontweight: FontWeight.w400,
//                             clrtxt: Color(0xff4D4D4D),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(
//                   height: MediaQuery.sizeOf(context).height * 0.03,
//                 ),
//                 SizedBox(
//                   height: MediaQuery.sizeOf(context).height * 0.1,
//                 ),
//                 InkWell(
//                   onTap: () {
//                     customBottomSheetsiv(context);
//                   },
//                   child: const ProButton(
//                     text: "Continue",
//                     clr: Color(0xff24B0FF),
//                     clrtext: Color(0xffFFFFFF),
//                   ),
//                 )
//               ],
//             ),
//           ),
//         );
//       });
// }
