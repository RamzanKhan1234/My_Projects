// import 'package:flutter/material.dart';
// import 'package:oddoc/custom_widgets/ProFileContant/probutton.dart';
// import 'package:oddoc/custom_widgets/ProFileContant/profileheading.dart';
// import 'package:oddoc/custom_widgets/ProFileContant/protext.dart';
// import 'package:oddoc/custom_widgets/ProFileContant/protextfeild.dart';
// import 'package:oddoc/custom_widgets/ProFileContant/protxtbtn.dart';
// import 'package:oddoc/custom_widgets/ProFileContant/textfeildheading.dart';
// import 'package:oddoc/custom_widgets/arrowbtn.dart';
// import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';
// import 'package:oddoc/screens/Sponserd/profilescreen1point3.dart';

// class ProfileScreen1Point2 extends StatefulWidget {
//   const ProfileScreen1Point2({super.key});

//   @override
//   State<ProfileScreen1Point2> createState() => _ProfileScreen1Point2State();
// }

// class _ProfileScreen1Point2State extends State<ProfileScreen1Point2> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SingleChildScrollView(
//         child: SafeArea(
//           child: SingleChildScrollView(
//             child: Column(
//               children: [
//                 CircileBtn(
//                   onpress: () {
//                     Navigator.pop(context);
//                   },
//                 ),
//                 LinearProgressIndicator(
//                   value: 0.5,
//                   minHeight: MediaQuery.sizeOf(context).height * 0.008,
//                   color: const Color(0xff24B0FF),
//                   // valueColor: Colors.deepPurple,
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.only(left: 10, right: 10),
//                   child: Column(
//                     children: [
//                       const SizedBox(
//                         height: 30,
//                       ),
//                       const Align(
//                         alignment: Alignment.topLeft,
//                         child: ProHeadings(
//                           text:
//                               "Proceed with Adnan as your Sponser / Team Leader",
//                         ),
//                       ),
//                       const SizedBox(
//                         height: 20,
//                       ),
//                       const ProText(
//                         text:
//                             "Please enter the username of your sponser in the field below",
//                       ),
//                       const SizedBox(
//                         height: 30,
//                       ),
//                       const Align(
//                         alignment: Alignment.bottomLeft,
//                         child: ProTextFeildHeading(
//                           text: "Sponser",
//                         ),
//                       ),
//                       const SizedBox(
//                         height: 10,
//                       ),
//                       ProTextFormFeild(
//                         text: "@adnan.dogar",
//                       ),
//                       SizedBox(
//                         height: MediaQuery.sizeOf(context).height * 0.1,
//                       ),
//                       Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Image.asset("Assets/images/profilescreen1point3.png"),
//                           SizedBox(
//                             height: MediaQuery.sizeOf(context).height * 0.015,
//                           ),
//                           SizedBox(
//                             height: MediaQuery.sizeOf(context).height * 0.05,
//                             width: MediaQuery.sizeOf(context).width * 0.3,
//                             child: const OdDocText(
//                               textAlign: TextAlign.center,
//                               text: "Adnan  Sarwar @adnan.sarwar",
//                               fontfamily: "Poppins",
//                               fontsize: 12,
//                               fontweight: FontWeight.w400,
//                               clrtxt: Color(0xff000000),
//                             ),
//                           )
//                         ],
//                       ),
//                       SizedBox(
//                         height: MediaQuery.sizeOf(context).height * 0.085,
//                       ),
//                       InkWell(
//                         onTap: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (_) => const ProflieScreen1Point3(),
//                             ),
//                           );
//                         },
//                         child: const ProButton(
//                           text: "Cofnirm",
//                           clr: Color(0xff24B0FF),
//                           clrtext: Color(0xffFFFFFF),
//                         ),
//                       ),
//                       SizedBox(
//                         height: MediaQuery.sizeOf(context).height * 0.01,
//                       ),
//                       ProTxtBtn(
//                         onpress: () {},
//                         text: "skip",
//                       )
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
