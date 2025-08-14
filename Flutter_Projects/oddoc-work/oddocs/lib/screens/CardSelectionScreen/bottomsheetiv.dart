import 'package:flutter/material.dart';
import 'package:oddoc/custom_widgets/ProFileContant/probutton.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';
import 'package:oddoc/screens/zoomindrower/drawers.dart';

class CustomBottomSheetIV extends StatefulWidget {
  const CustomBottomSheetIV({super.key});

  @override
  State<CustomBottomSheetIV> createState() => _CustomBottomSheetIVState();
}

class _CustomBottomSheetIVState extends State<CustomBottomSheetIV> {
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
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset("Assets/images/cardbottomsheetupdated/bottomiv.png"),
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
                          text: "Congratulation",
                          fontsize: 28,
                          fontfamily: "Poppins",
                          fontweight: FontWeight.w500,
                          clrtxt: Color(0xff45B52A),
                        ),
                        OdDocText(
                          text: "You have successfully purchase the card",
                          fontsize: 14,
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
                height: MediaQuery.sizeOf(context).height * 0.09,
              ),
              InkWell(
                onTap: () {
                  Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const CustomDrower()),
                      (route) => false);
                },
                child: const ProButton(
                  text: "Continue",
                  clr: Color(0xff24B0FF),
                  clrtext: Color(0xffFFFFFF),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

// void customBottomSheetsiv(BuildContext context) {
//   showModalBottomSheet(
//     context: context,
//     builder: (BuildContext mcontext) {
//       return Container(
//         height: MediaQuery.sizeOf(context).height * 0.5,
//         width: double.infinity,
//         decoration: const BoxDecoration(
//           color: Color(0xffFFFFFF),
//           borderRadius: BorderRadius.only(
//               topLeft: Radius.circular(16.0), topRight: Radius.circular(16.0)),
//         ),
//         child: Padding(
//           padding: const EdgeInsets.only(left: 20, right: 20),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Image.asset("Assets/images/cardbottomsheetupdated/bottomiv.png"),
//               SizedBox(
//                 height: MediaQuery.sizeOf(context).height * 0.03,
//               ),
//               const SizedBox(
//                 width: double.infinity,
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Column(
//                       children: [
//                         OdDocText(
//                           text: "Congratulation",
//                           fontsize: 28,
//                           fontfamily: "Poppins",
//                           fontweight: FontWeight.w500,
//                           clrtxt: Color(0xff45B52A),
//                         ),
//                         OdDocText(
//                           text: "You have successfully purchase the card",
//                           fontsize: 14,
//                           fontfamily: "Poppins",
//                           fontweight: FontWeight.w400,
//                           clrtxt: Color(0xff4D4D4D),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(
//                 height: MediaQuery.sizeOf(context).height * 0.09,
//               ),
//               InkWell(
//                 onTap: () {
//                   Navigator.push(context,
//                       MaterialPageRoute(builder: (_) => const CustomDrower()));
//                 },
//                 child: const ProButton(
//                   text: "Continue",
//                   clr: Color(0xff24B0FF),
//                   clrtext: Color(0xffFFFFFF),
//                 ),
//               )
//             ],
//           ),
//         ),
//       );
//     },
//   );
// }
