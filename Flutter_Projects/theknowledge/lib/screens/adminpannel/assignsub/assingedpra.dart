import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/customwidget/customtext.dart';

// class Prcts extends StatelessWidget {
//   const Prcts({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final List<String> classes = [
//       'class1',
//       'class2',
//     ];
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Assigned Subjects'),
//         backgroundColor: Colors.blueAccent,
//         centerTitle: true,
//       ),
//       body: Column(
//         children: [
//           InkWell(
//             onTap: () {
//               // context.read<AuthCubit>().getSubjectByClass(classes[0]);
//               context.read<AuthCubit>().getSubjectByClass(classes[0]);
//             },
//             child: Container(
//               color: Colors.green,
//               height: 200,
//               width: 200,
//             ),
//           ),
//           // BlocBuilder<AuthCubit, ApiState>(builder: (context, state) {
//           //   if (state.getSubjectByClass?.subjects != null) {
//           //     // var pinky = state.getSubjectByClass!.subjects;
//           //     // print('Subjects: ${state.getSubjectByClass!.subjects}');
//           //     return Container(
//           //       color: Colors.blue,
//           //       height: 200,
//           //       width: 200,
//           //     );
//           //   } else if (state.getSubjectByClass?.message != null) {
//           //     print('Message: ${state.getSubjectByClass!.message}');
//           //     return Container(
//           //       color: Colors.red,
//           //       height: 200,
//           //       width: 200,
//           //       child: Center(child: Text(state.getSubjectByClass!.message!)),
//           //     );
//           //   } else {
//           //     print(state.getSubjectByClass?.subjects.toString());
//           //     return Container(
//           //       color: Colors.grey,
//           //       height: 200,
//           //       width: 200,
//           //       child: Center(child: Text('No data')),
//           //     );
//           //   }
//           // }),
//           // BlocBuilder<AuthCubit, ApiState>(
//           //   builder: (context, state) {
//           //     if (state.getSubjectByClass != null) {
//           //       final sub = state.getSubjectByClass!.subjects!
//           //           .map((subject) => subject.subjects)
//           //           .toList();
//           //       return Container(
//           //         child: SingleChildScrollView(
//           //             child: Row(
//           //           children: List.generate(
//           //               sub.length, (index) => Text(sub[index].toString())),
//           //         )),
//           //       );
//           //     } else {
//           //       return Text('not finet');
//           //     }
//           //   },
//           // ),
//           classandsub(classes[0]),
//         ],
//       ),
//     );
//   }

//   Widget classandsub(String cls) {
//     return BlocBuilder<AuthCubit, ApiState>(builder: (context, state) {
//       // if(state.getSubjectByClass != null)
//       // subjects
//       // bool isSelected = state.getSubjectByClass == cls;
//       if (state.selectsubject != null) {
//         var sub = state.getSubjectByClass!.subjects!
//             .map((Subject) => Subject.subjects);
//         print('is selected is working');
//         return InkWell(
//           onTap: () {
//             // context.read<AuthCubit>().getSubjectByClass(cls);
//             // if (state.getSubjectByClass!.subjects != null) {
//             //   print(
//             //       'this is not fix :${state.getSubjectByClass!.subjects.toString()}');
//             // } else {
//             //   print('not find an error');
//             // }
//             // context.read<AuthCubit>().selectClass(cls);
//             // context.read<AuthCubit>().loadsubject();
//             // ApiRepository().getSubjectByClass('class');
//             // print(cls);
//             // print(state.subjects.toString());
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
//         var sub = state.getSubjectByClass!.subjects!
//             .map((Subject) => Subject.subjects);
//         return Column(
//           children: [
//             Align(
//               alignment: Alignment.topLeft,
//               child: InkWell(
//                 onTap: () {
//                   context.read<AuthCubit>().deselectClass();
//                   print('it is working');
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
//               child: state.getSubjectByClass == null ||
//                       state.getSubjectByClass.toString().isEmpty
//                   ? Center(child: Text('No subjects available'))
//                   : Row(
//                       children: List.generate(
//                         sub.length,
//                         (index) => Row(
//                           children: [
//                             InkWell(
//                               onTap: () {
//                                 print(
//                                     'this is not fix ${state.getSubjectByClass!.subjects!.map((subject) => subject.subjects)}');
//                                 context
//                                     .read<AuthCubit>()
//                                     .toggleSubject(sub.toString()[index]);
//                                 print('check this');
//                               },
//                               child: Container(
//                                 height: 70,
//                                 width: 200,
//                                 padding: const EdgeInsets.all(10),
//                                 decoration: BoxDecoration(
//                                   color: state.selectsubject!.contains([index])
//                                       ? Colors.greenAccent
//                                       : Colors.blue,
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 child: Text(state.subjects![index]),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//             ),
//           ],
//         );
//       }
//     });
//   }
// }

// class Prcts extends StatelessWidget {
//   const Prcts({super.key});

//   @override
//   Widget build(BuildContext context) {
//     List<String> cls = ['class1', 'class2', 'class3', 'class4'];
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Assigned Subject'),
//       ),
//       body: Column(
//         children: [
//           BlocBuilder<AuthCubit, ApiState>(builder: (context, state) {
//             if (state.getSubjectByClass != null &&
//                 state.getSubjectByClass!.subjects != null) {
//               var sub = state.getSubjectByClass!.subjects!
//                   .map((Subjects) => Subjects.subjects)
//                   .toList();
//               print('pre test for prgraming $sub');
//               return Container(
//                 height: 300,
//                 child: SingleChildScrollView(
//                   child: Column(
//                     children: [
//                       Container(
//                         height: 200,
//                         width: 400,
//                         child: ListView.builder(
//                             itemCount: cls.length,
//                             scrollDirection: Axis.horizontal,
//                             itemBuilder: (context, index) {
//                               return Row(
//                                 children: [
//                                   InkWell(
//                                     onTap: () {
//                                       context
//                                           .read<AuthCubit>()
//                                           .getSubjectByClass(cls[index]);
//                                     },
//                                     child: Container(
//                                       height: 100,
//                                       width: 200,
//                                       color: Colors.yellow,
//                                       child: customText(
//                                         context: context,
//                                         text: cls[index],
//                                         textclr: Colors.black,
//                                         fontSize: 20,
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               );
//                             }),
//                       ),
//                       Row(
//                         children: List.generate(
//                           sub.length,
//                           (index) => Row(
//                             children: [
//                               InkWell(
//                                 onTap: () {
//                                   context.read<AuthCubit>().toggleSubject(
//                                       sub[index] ?? 'nothing');
//                                   // print('final test ${sub.toList()}');
//                                 },
//                                 child: Container(
//                                   height: 70,
//                                   width: 200,
//                                   padding: const EdgeInsets.all(10),
//                                   decoration: BoxDecoration(
//                                     color:
//                                             state.selectsubject!.contains(
//                                                 sub[index] ?? 'nothing')
//                                         ? Colors.greenAccent
//                                         : Colors.blue,
//                                     borderRadius: BorderRadius.circular(8),
//                                   ),
//                                   child:
//                                       Text(sub[index] ?? 'not'),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             } else {
//               return Container(
//                 height: 200,
//                 width: 400,
//                 child: ListView.builder(
//                     scrollDirection: Axis.horizontal,
//                     itemCount: cls.length,
//                     itemBuilder: (context, index) {
//                       return Column(
//                         children: [
//                           InkWell(
//                             onTap: () {
//                               context
//                                   .read<AuthCubit>()
//                                   .getSubjectByClass(cls[index]);
//                             },
//                             child: Container(
//                               height: 100,
//                               width: 400,
//                               color: Colors.yellow,
//                               child: customText(
//                                 context: context,
//                                 text: cls[index],
//                                 textclr: Colors.black,
//                                 fontSize: 20,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ),
//                         ],
//                       );
//                     }),
//               );
//             }
//           }),
//           SizedBox(
//             height: 40,
//           ),
//           BlocBuilder<AuthCubit, ApiState>(builder: (context, state) {
//             if (state.selectsubject == null) {
//               return Container();
//             } else {
//               return Padding(
//                 padding: const EdgeInsets.only(left: 10, right: 10),
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   children: [
//                     customText(
//                         context: context,
//                         text: "Assigned Subject to Student",
//                         fontSize: 25,
//                         fontWeight: FontWeight.w500),
//                     Container(
//                       height: 150,
//                       width: double.infinity,
//                       decoration: BoxDecoration(
//                         color: Colors.lightGreen,
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                       child: Row(
//                         children: [
//                           const SizedBox(
//                             width: 10,
//                           ),
//                           customText(
//                             context: context,
//                             text: "Student Name: ",
//                             fontSize: 20,
//                             fontWeight: FontWeight.w500,
//                           ),
//                           const SizedBox(
//                             width: 10,
//                           ),
//                           customText(
//                             context: context,
//                             text: "Student roll: ",
//                             fontSize: 20,
//                             fontWeight: FontWeight.w500,
//                           ),
//                           const SizedBox(
//                             width: 10,
//                           ),
//                           customText(
//                             context: context,
//                             text: "Student class: ",
//                             fontSize: 20,
//                             fontWeight: FontWeight.w500,
//                           ),
//                           const SizedBox(
//                             width: 25,
//                           ),
//                           Container(
//                             height: 100,
//                             width: 600,
//                             decoration: BoxDecoration(
//                                 color: Colors.tealAccent,
//                                 borderRadius: BorderRadius.circular(10)),
//                             child: SingleChildScrollView(
//                               scrollDirection: Axis.horizontal,
//                               child: Row(
//                                 children: List.generate(
//                                   state.selectsubject!.length,
//                                   (index) => Row(
//                                     children: [
//                                       const SizedBox(
//                                         width: 10,
//                                       ),
//                                       Container(
//                                         height: 50,
//                                         width: 120,
//                                         decoration: BoxDecoration(
//                                           color: Colors.blueAccent,
//                                           borderRadius:
//                                               BorderRadius.circular(10),
//                                         ),
//                                         child: Center(
//                                           child:
//                                               Text(state.selectsubject![index]),
//                                         ),
//                                       ),
//                                       const SizedBox(
//                                         width: 10,
//                                       ),
//                                     ],
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                           const SizedBox(
//                             width: 50,
//                           ),
//                           adminbtn(
//                               context: context,
//                               text: "Submit",
//                               btnheight: 0.07,
//                               btnwidth: 0.1),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               );
//             }
//           }),
//         ],
//       ),
//     );
//   }
// }

class Prcts extends StatelessWidget {
  const Prcts({super.key});

  @override
  Widget build(BuildContext context) {
    List<String>? cls = [
      '1',
      '2',
      'class3',
      'class4',
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Text('last chance'),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            // InkWell(
            //   onTap: () {
            //     ApiRepository().assignedsubteach();
            //   },
            //   child: Container(
            //     height: 200,
            //     width: 200,
            //     color: Colors.pink,
            //   ),
            // ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  height: 100,
                  width: 200,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(width: 1, color: Colors.black)),
                  child: Center(
                    child: customText(
                      context: context,
                      text: "Select Class",
                      fontWeight: FontWeight.w600,
                      fontSize: 20,
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(width: 1),
                  ),
                  height: 150,
                  width: 600,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: cls.length,
                    itemBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.only(left: 15, right: 15),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          InkWell(
                            onTap: () {
                              context
                                  .read<AuthCubit>()
                                  .getSubjectByClass(cls[index]);
                              print(cls[index]);
                            },
                            child: Container(
                              height: 100,
                              width: 200,
                              decoration: BoxDecoration(
                                color: Colors.blue,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Center(
                                child: customText(
                                  context: context,
                                  text: cls[index],
                                  fontSize: 20,
                                  fontWeight: FontWeight.w300,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            // Container(
            //   height: 200,
            //   width: 200,
            //   child:
            //       BlocBuilder<AuthCubit, ApiState>(builder: (context, state) {
            //     if (state.getSubjectByClass != null &&
            //         state.getSubjectByClass!.subjects!
            //                 .map((index) => index.clas)
            //                 .toList() !=
            //             []) {
            //       String clse =
            //           state.getSubjectByClass!.subjects![0].clas.toString();
            //       List<String?> sub = state.getSubjectByClass!.subjects!
            //           .map((index) => index.subjects)
            //           .toList();
            //       // print(clse);
            //       // print(sub);
            //       return SizedBox(
            //         height: 200,
            //         width: 400,
            //         child: ListView.builder(
            //             itemCount: sub.length,
            //             scrollDirection: Axis.horizontal,
            //             itemBuilder: (context, index) {
            //               return Column(
            //                 children: [
            //                   InkWell(
            //                     onTap: () {
            //                       context.read<AuthCubit>().toggleSubject(
            //                           clse, sub[index] ?? 'empty');
            //                     },
            //                     child: Container(
            //                       height: 150,
            //                       width: 300,
            //                       color: Colors.green,
            //                       child: Text('$clse : ${sub[index]}'),
            //                     ),
            //                   )
            //                 ],
            //               );
            //             }),
            //       );
            //     } else {
            //       return Container(
            //           // height: 200,
            //           // width: 400,
            //           // color: Colors.pink,
            //           // child: const Text('not class and subject found'),
            //           );
            //     }
            //   }),
            // ),
            SizedBox(
              height: 200,
              width: double.infinity,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Container(
                    height: 100,
                    width: 200,
                    decoration: BoxDecoration(
                      border: Border.all(width: 1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: customText(
                        context: context,
                        text: "Select Subject",
                        fontSize: 25,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Container(
                    width: 600,
                    height: 150,
                    decoration: BoxDecoration(
                        border: Border.all(
                          width: 1,
                          color: Colors.black,
                        ),
                        borderRadius: BorderRadius.circular(
                          10,
                        )),
                    child: BlocBuilder<AuthCubit, ApiState>(
                        builder: (context, state) {
                      if (state.getSubjectByClass != null) {
                        final clsin = state.getSubjectByClass!.subjects![0].clas
                            .toString();
                        final sublist = state.getSubjectByClass!.subjects!
                            .map((e) => e.subjects)
                            .toList();
                        return ListView.builder(
                            itemCount: sublist.length,
                            scrollDirection: Axis.horizontal,
                            itemBuilder: (context, index) {
                              return Padding(
                                padding:
                                    const EdgeInsets.only(left: 10, right: 10),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        context.read<AuthCubit>().toggleSubject(
                                            clsin, sublist[index] ?? 'empty');
                                      },
                                      child: Container(
                                        height: 100,
                                        width: 200,
                                        decoration: BoxDecoration(
                                            color: Colors.green,
                                            borderRadius:
                                                BorderRadius.circular(10)),
                                        child: Center(
                                          child: customText(
                                              context: context,
                                              text:
                                                  '$clsin : ${sublist[index]}',
                                              fontSize: 15,
                                              fontWeight: FontWeight.w500),
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              );
                            });
                      }
                      return Container(
                        child: Center(
                          child: customText(
                              context: context,
                              text: "Class not selected",
                              textclr: Colors.black,
                              fontSize: 15,
                              fontWeight: FontWeight.w500),
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            BlocBuilder<AuthCubit, ApiState>(builder: (context, state) {
              if (state.selectsubject != null) {
                print(state.selectsubject);
                print(state.selectedClass);
                // return Container();
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    SizedBox(
                      height: 100,
                      width: 600,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: List.generate(
                            state.selectsubject!.length,
                            (index) => Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(
                                      left: 10, right: 10),
                                  child: Container(
                                      decoration: BoxDecoration(
                                          color: Colors.purple,
                                          borderRadius:
                                              BorderRadius.circular(10)),
                                      child: Center(
                                        child: customText(
                                            context: context,
                                            text:
                                                " ${state.selectedClass![index]} : ${state.selectsubject![index]} ",
                                            fontSize: 15,
                                            fontWeight: FontWeight.w500,
                                            textclr: Colors.white),
                                      )),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        context.read<AuthCubit>().assignedSubT(
                              state.selectedClass!.toList(),
                              state.selectsubject!.toList(),
                            );
                        // state.selectedClass == null;
                        // state.selectsubject == null;
                        // ApiRepository().assignedsubteach(
                        //     state.selectsubject!.toList(),
                        //     state.selectedClass!.toList());
                      },
                      child: Container(
                        height: 50,
                        width: 120,
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: customText(
                              context: context,
                              text: "Submit",
                              fontSize: 15,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    )
                  ],
                );
              } else {
                return Container(
                  child: customText(
                      context: context,
                      text: "Select the subject and class",
                      fontSize: 15,
                      fontWeight: FontWeight.w500),
                );
              }
            }),
          ],
        ),
      ),
    );
  }
}
