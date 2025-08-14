// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:theknowledge/cubit/auth_cubit.dart';
// import 'package:theknowledge/cubit/auth_state.dart';
// import 'package:theknowledge/customwidget/adminbtn.dart';
// import 'package:theknowledge/customwidget/customtext.dart';
// import 'package:theknowledge/screens/adminpannel/customappbart.dart';

// class AssignedSubject1 extends StatelessWidget {
//   const AssignedSubject1({super.key});

//   @override
//   Widget build(BuildContext context) {
//     List<String> classes = [
//       "Class1",
//       "Class2",
//       "Class3",
//       "Class4",
//       "Class5",
//       "Class6",
//       "Class7",
//       "Class8",
//       "Class9",
//       "Class10"
//     ];
//     return Scaffold(
//       body: Column(
//         children: [
//           customAppBar(
//             context: context,
//             appbartxt: "App Bar",
//           ),
//           Padding(
//             padding: const EdgeInsets.only(left: 10, right: 10),
//             child: Column(
//               children: [
//                 BlocBuilder<AuthCubit, ApiState>(
//                   builder: (context, state) {
//                     return Container(
//                       // height: 600,
//                       child: SingleChildScrollView(
//                         child: Column(
//                           children: [
//                             classandsub(classes[0], state.subjects),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//                 BlocBuilder<AuthCubit, ApiState>(
//                   builder: (context, state) {
//                     return Container(
//                       // height: 600,
//                       child: SingleChildScrollView(
//                         child: Column(
//                           children: [
//                             classandsub(classes[1], state.subjects),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//                 BlocBuilder<AuthCubit, ApiState>(
//                   builder: (context, state) {
//                     print(state.selectsubject);
//                     if (state.selectsubject!.isEmpty) {
//                       return Container();
//                     } else {
//                       return Padding(
//                         padding: const EdgeInsets.only(left: 10, right: 10),
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.start,
//                           children: [
//                             customText(
//                                 context: context,
//                                 text: "Assigned Subject to Student",
//                                 fontSize: 25,
//                                 fontWeight: FontWeight.w500),
//                             Container(
//                               height: 150,
//                               width: double.infinity,
//                               decoration: BoxDecoration(
//                                 color: Colors.lightGreen,
//                                 borderRadius: BorderRadius.circular(10),
//                               ),
//                               child: Row(
//                                 children: [
//                                   const SizedBox(
//                                     width: 10,
//                                   ),
//                                   customText(
//                                     context: context,
//                                     text: "Student Name: ",
//                                     fontSize: 20,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                   const SizedBox(
//                                     width: 10,
//                                   ),
//                                   customText(
//                                     context: context,
//                                     text: "Student roll: ",
//                                     fontSize: 20,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                   const SizedBox(
//                                     width: 10,
//                                   ),
//                                   customText(
//                                     context: context,
//                                     text: "Student class: ",
//                                     fontSize: 20,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                   const SizedBox(
//                                     width: 25,
//                                   ),
//                                   Container(
//                                     height: 100,
//                                     width: 600,
//                                     decoration: BoxDecoration(
//                                         color: Colors.tealAccent,
//                                         borderRadius:
//                                             BorderRadius.circular(10)),
//                                     child: SingleChildScrollView(
//                                       scrollDirection: Axis.horizontal,
//                                       child: Row(
//                                         children: List.generate(
//                                           state.selectsubject!.length,
//                                           (index) => Row(
//                                             children: [
//                                               const SizedBox(
//                                                 width: 10,
//                                               ),
//                                               Container(
//                                                 height: 50,
//                                                 width: 120,
//                                                 decoration: BoxDecoration(
//                                                   color: Colors.blueAccent,
//                                                   borderRadius:
//                                                       BorderRadius.circular(10),
//                                                 ),
//                                                 child: Center(
//                                                   child: Text(state
//                                                       .selectsubject![index]),
//                                                 ),
//                                               ),
//                                               const SizedBox(
//                                                 width: 10,
//                                               ),
//                                             ],
//                                           ),
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                   const SizedBox(
//                                     width: 50,
//                                   ),
//                                   adminbtn(
//                                       context: context,
//                                       text: "Submit",
//                                       btnheight: 0.07,
//                                       btnwidth: 0.1),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       );
//                     }
//                   },
//                 ),
//               ],
//             ),
//           )
//         ],
//       ),
//     );
//   }

//   Widget classandsub(String cls, List<String>? subject) {
//     return BlocBuilder<AuthCubit, ApiState>(builder: (context, state) {
//       // togglesub = state.subjects!;
//       subject = state.subjects;
//       if (state.subjects == null) {
//         return InkWell(
//           onTap: () {
//             context.read<AuthCubit>().toggled();
//           },
//           child: Align(
//             alignment: Alignment.topLeft,
//             child: Container(
//               child: adminbtn(
//                 context: context,
//                 text: cls,
//               ),
//             ),
//           ),
//         );
//       } else {
//         return Column(
//           children: [
//             Align(
//               alignment: Alignment.topLeft,
//               child: InkWell(
//                 onTap: () {
//                   context.read<AuthCubit>().toggled();
//                   // context.read<AuthCubit>().toggleSubject();
//                 },
//                 child: Container(
//                   child: adminbtn(
//                     context: context,
//                     text: cls,
//                   ),
//                 ),
//               ),
//             ),
//             const SizedBox(
//               height: 10,
//             ),
//             SingleChildScrollView(
//               scrollDirection: Axis.horizontal,
//               child: Row(
//                 children: List.generate(
//                   state.subjects!.length,
//                   (index) => Row(
//                     children: [
//                       InkWell(
//                         onTap: () {
//                           context
//                               .read<AuthCubit>()
//                               .toggleSubject(state.subjects![index]);
//                         },
//                         child: Container(
//                           height: 70,
//                           width: 200,
//                           padding: const EdgeInsets.all(10),
//                           decoration: BoxDecoration(
//                             color:
//                                 state.selectsubject!.contains(subject![index])
//                                     ? Colors.greenAccent
//                                     : Colors.blue,
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                           child: Text(state.subjects![index]),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//           ],
//         );
//       }
//     });
//   }
// }
