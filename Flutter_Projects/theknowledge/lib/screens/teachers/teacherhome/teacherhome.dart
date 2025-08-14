import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/apirepositry.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/cubit/teacher_cubit/teacher_cubit.dart';
import 'package:theknowledge/customwidget/customtext.dart';

// class TeacherHome extends StatelessWidget {
//   const TeacherHome({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final classes = ["Class 5", "Class 6", "Class 7", "Class 8", "Class 9"];
//     final subjects = [
//       "English",
//       "Urdu",
//       "Mathe",
//       "Chemistry",
//       "Physics",
//     ];
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Home"),
//         centerTitle: true,
//         backgroundColor: Colors.blue,
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.only(left: 10, right: 10),
//             child: Column(
//               children: List.generate(
//                 classes.length,
//                 (index) => Column(
//                   children: [
//                     const SizedBox(
//                       height: 10,
//                     ),
//                     Card(
//                       elevation: 5,
//                       child: SizedBox(
//                         height: 100,
//                         width: double.infinity,
//                         child: Column(
//                           children: [
//                             Row(
//                               children: [
//                                 customText(
//                                     context: context,
//                                     text: "Subject:   ${subjects[index]}",
//                                     fontSize: 20,
//                                     fontWeight: FontWeight.w600),
//                                 customText(
//                                     context: context,
//                                     text: "",
//                                     fontSize: 20,
//                                     fontWeight: FontWeight.w600),
//                               ],
//                             )
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

class TeacherHome extends StatelessWidget {
  const TeacherHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Select Subject"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Container(
        child: Column(
          children: [
            // InkWell(
            //   onTap: () {
            //     // context.read<TeacherCubit>().teacherViewSub();
            //     // ApiRepository().stdlistbyclassandsub();
            //     context.read<TeacherCubit>().stdListByClassAndSub('1', 'english');
            //     // ApiRepository().storeAttendance();
            //   },
            //   child: Container(
            //     height: 200,
            //     width: 200,
            //     color: Colors.black,
            //   ),
            // ),
            // Column(
            //   children: List.generate(length, generator),
            // )

            BlocBuilder<TeacherCubit, ApiState>(builder: (context, state) {
              if (state.teacherViewSub != null) {
                final incls = state.teacherViewSub!.assignedSubjects!
                    .map((e) => e.clas)
                    .toList();
                final insub = state.teacherViewSub!.assignedSubjects!
                    .map((e) => e.subject)
                    .toList();
                return Padding(
                  padding: const EdgeInsets.only(left: 10, right: 10),
                  child: SizedBox(
                    height: 300,
                    child: ListView.builder(
                        itemCount: incls.length,
                        itemBuilder: (context, index) {
                          return Column(
                            children: [
                              Card(
                                elevation: 5,
                                child: InkWell(
                                  onTap: () {
                                    ApiRepository().stdlistbyclassandsub();
                                  },
                                  child: Container(
                                    child: Column(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                              left: 10, right: 10),
                                          child: Row(
                                            children: [
                                              customText(
                                                  context: context,
                                                  text: 'Class',
                                                  fontSize: 20,
                                                  fontWeight: FontWeight.w600),
                                              const Spacer(),
                                              customText(
                                                  context: context,
                                                  text: '${incls[index]}',
                                                  fontSize: 20,
                                                  fontWeight: FontWeight.w600),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 10,
                                        ),
                                        customText(
                                            context: context,
                                            text: 'Subject:     '
                                                '${insub[index]}',
                                            fontSize: 20,
                                            fontWeight: FontWeight.w600),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        }),
                  ),
                );
              }
              // else if(state.teacherViewSub =)
              return InkWell(
                onTap: () {
                  context
                      .read<TeacherCubit>()
                      .stdListByClassAndSub('1', 'english');
                },
                child: Container(
                  height: 200,
                  width: 200,
                  color: Colors.black,
                ),
              );
            }),
            BlocBuilder<TeacherCubit, ApiState>(
              builder: (context, state) {
                if (state.stdListByClassAndSub != null) {
                  // final inid = state.stdListByClassAndSub!.studentList!
                  //     .map((e) => e.id)
                  //     .toList();
                  // final insub = state.stdListByClassAndSub!.studentList!
                  //     .map((e) => e.subject)
                  //     .toList();
                  // final incls = state.stdListByClassAndSub!.studentList!
                  //     .map((e) => e.clas)
                  //     .toList();
                  // final inname = state.stdListByClassAndSub!.studentList!
                  //     .map((e) => e.stdName)
                  //     .toList();
                  // final inroll = state.stdListByClassAndSub!.studentList!
                  //     .map((e) => e.rollNo)
                  //     .toList();
                  final students = state.stdListByClassAndSub!.studentList!;
                  // List<String?> a = List<String?>.filled(inid.length, null);
                  return Column(children: [
                    SizedBox(
                      height: 400,
                      width: double.infinity,
                      child: ListView.builder(
                          // scrollDirection: Axis.vertical,
                          itemCount: students.length,
                          itemBuilder: (context, index) {
                            final student = students[index];
                            final status =
                                state.attendancestatus[student.id.toString()] ??
                                    '';
                            return Padding(
                              padding: const EdgeInsets.all(10),
                              child: Container(
                                height: 220,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(width: 1),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Column(
                                    children: [
                                      Row(
                                        children: [
                                          customText(
                                            context: context,
                                            text: student.stdName,
                                            fontSize: 20,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          const Spacer(),
                                          customText(
                                            context: context,
                                            text: student.rollNo,
                                            fontSize: 20,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ],
                                      ),
                                      const SizedBox(),
                                      Row(
                                        children: [
                                          customText(
                                            context: context,
                                            text: student.subject,
                                            fontSize: 20,
                                            fontWeight: FontWeight.w300,
                                          ),
                                          const Spacer(),
                                          customText(
                                            context: context,
                                            text: student.clas,
                                            fontSize: 20,
                                            fontWeight: FontWeight.w300,
                                          ),
                                        ],
                                      ),
                                      const SizedBox(
                                        height: 5,
                                      ),
                                      Container(
                                        height: 1,
                                        width: double.infinity,
                                        color: Colors.black,
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      Container(
                                        height: 50,
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(width: 1)),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceEvenly,
                                          children: [
                                            InkWell(
                                              onTap: () {
                                                context
                                                    .read<TeacherCubit>()
                                                    .updateAttendanceStatus(
                                                      student.stdName ??
                                                          'not fount',
                                                      student.subject ??
                                                          'not found',
                                                      student.rollNo ??
                                                          'not found',
                                                      student.clas ??
                                                          'not found',
                                                      student.stdId ??
                                                          'not found',
                                                      'present',
                                                    );
                                                // context
                                                //     .read<TeacherCubit>()
                                                //     .updateAttendanceStatus(
                                                //         student.id.toString(),
                                                //         'present');
                                                // a[index] = 'present';
                                                // print(state.attendancestatus);
                                                // print(student.id);
                                              },
                                              child: Container(
                                                height: 40,
                                                width: 100,
                                                decoration: BoxDecoration(
                                                  color: (state.stdidatt !=
                                                              null &&
                                                          state.stdattendacneatt !=
                                                              null)
                                                      ? (state.stdidatt!.contains(
                                                                  student
                                                                      .stdId) &&
                                                              state.stdattendacneatt![state
                                                                      .stdidatt!
                                                                      .indexOf(student
                                                                          .stdId
                                                                          .toString())] ==
                                                                  'present'
                                                          ? Colors.yellow
                                                          : Colors.blue)
                                                      : Colors.blue,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  border: Border.all(width: 1),
                                                ),
                                                child: Center(
                                                  child: customText(
                                                      context: context,
                                                      text: 'present'),
                                                ),
                                              ),
                                            ),
                                            InkWell(
                                              onTap: () {
                                                context
                                                    .read<TeacherCubit>()
                                                    .updateAttendanceStatus(
                                                      student.stdName ??
                                                          'not fount',
                                                      student.subject ??
                                                          'not found',
                                                      student.rollNo ??
                                                          'not found',
                                                      student.clas ??
                                                          'not found',
                                                      student.stdId ??
                                                          'not found',
                                                      'absent',
                                                    );
                                                // context
                                                //     .read<TeacherCubit>()
                                                //     .updateAttendanceStatus(
                                                //        );
                                                // a[index] = 'absent';
                                                // print(a);
                                                // print(state.attendancestatus);
                                              },
                                              child: Container(
                                                height: 40,
                                                width: 100,
                                                decoration: BoxDecoration(
                                                  color: (state.stdidatt !=
                                                              null &&
                                                          state.stdattendacneatt !=
                                                              null)
                                                      ? (state.stdidatt!.contains(
                                                                  student
                                                                      .stdId) &&
                                                              state.stdattendacneatt![state
                                                                      .stdidatt!
                                                                      .indexOf(student
                                                                          .stdId
                                                                          .toString())] ==
                                                                  'absent'
                                                          ? Colors.yellow
                                                          : Colors.blue)
                                                      : Colors.blue,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  border: Border.all(width: 1),
                                                ),
                                                child: Center(
                                                  child: customText(
                                                      context: context,
                                                      text: 'Absent'),
                                                ),
                                              ),
                                            ),
                                            InkWell(
                                              onTap: () {
                                                context
                                                    .read<TeacherCubit>()
                                                    .updateAttendanceStatus(
                                                      student.stdName ??
                                                          'not fount',
                                                      student.subject ??
                                                          'not found',
                                                      student.rollNo ??
                                                          'not found',
                                                      student.clas ??
                                                          'not found',
                                                      student.stdId ??
                                                          'not found',
                                                      'leave',
                                                    );
                                                // context
                                                //     .read<TeacherCubit>()
                                                //     .updateAttendanceStatus(
                                                //         student.stdName ??
                                                //             'not found',
                                                //         student.subject ??
                                                //             'not found',
                                                //         student.rollNo ??
                                                //             'not found',
                                                //         student.clas ?? 'not found',
                                                //         student.id.toString(),
                                                //         'leave');
                                                // context
                                                //     .read<TeacherCubit>()
                                                //     .updateAttendanceStatus(
                                                //         student.id.toString(),
                                                //         'leave');
                                                // a[index] = 'leave';
                                                // print(a);
                                                // print(state.attendancestatus);
                                              },
                                              child: Container(
                                                height: 40,
                                                width: 100,
                                                decoration: BoxDecoration(
                                                  color: (state.stdidatt !=
                                                              null &&
                                                          state.stdattendacneatt !=
                                                              null)
                                                      ? (state.stdidatt!.contains(
                                                                  student
                                                                      .stdId) &&
                                                              state.stdattendacneatt![state
                                                                      .stdidatt!
                                                                      .indexOf(student
                                                                          .stdId
                                                                          .toString())] ==
                                                                  'leave'
                                                          ? Colors.yellow
                                                          : Colors.blue)
                                                      : Colors.blue,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  border: Border.all(width: 1),
                                                ),
                                                child: Center(
                                                  child: customText(
                                                    context: context,
                                                    text: 'Leave',
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      // Card(
                                      //   elevation: 2,
                                      //   child: InkWell(
                                      //     onTap: () {
                                      //       context
                                      //           .read<TeacherCubit>()
                                      //           .storeStdAttendance(
                                      //             student.stdName![index],
                                      //             student.rollNo![index],
                                      //             student.subject![index],
                                      //             student.clas![index],
                                      //             state.attendancestatus
                                      //                 .toString(),
                                      //             student.id.toString(),
                                      //           );
                                      //     },
                                      //     child: Container(
                                      //       height: 50,
                                      //       width: double.infinity,
                                      //       decoration: BoxDecoration(
                                      //           borderRadius:
                                      //               BorderRadius.circular(10),
                                      //           border: Border.all(width: 1),
                                      //           color: Colors.blue),
                                      //       child: Center(
                                      //         child: customText(
                                      //           context: context,
                                      //           text: 'Submit',
                                      //           fontSize: 20,
                                      //           fontWeight: FontWeight.bold,
                                      //           textclr: Colors.white,
                                      //         ),
                                      //       ),
                                      //     ),
                                      //   ),
                                      // ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }),
                    ),
                    //   Card(
                    //     elevation: 2,
                    //     child: InkWell(
                    //       onTap: () {
                    //         context.read<TeacherCubit>().storeStdAttendance(
                    //               state.stdnameatt!.toList(),
                    //               state.stdrollatt!.toList(),
                    //               state.stdsubjectatt!.toList(),
                    //               state.stdclassatt!.toList(),
                    //               state.stdattendacneatt!.toList(),
                    //               state.stdidatt!.toList(),
                    //               // student.stdName![index],
                    //               // student.rollNo![index],
                    //               // student.subject![index],
                    //               // student.clas![index],
                    //               // state.attendancestatus.toString(),
                    //               // student.id.toString(),
                    //             );
                    //       },
                    //       child: Container(
                    //         height: 50,
                    //         width: double.infinity,
                    //         decoration: BoxDecoration(
                    //             borderRadius: BorderRadius.circular(10),
                    //             border: Border.all(width: 1),
                    //             color: Colors.blue),
                    //         child: Center(
                    //           child: customText(
                    //             context: context,
                    //             text: 'Submit',
                    //             fontSize: 20,
                    //             fontWeight: FontWeight.bold,
                    //             textclr: Colors.white,
                    //           ),
                    //         ),
                    //       ),
                    //     ),
                    //   ),
                    // ],
                  ]);
                } else if (state.storeAttendance != null) {
                  return Center(
                    child: Container(
                      child: const Icon(
                        Icons.done,
                        weight: 30,
                        color: Colors.amber,
                      ),
                    ),
                  );
                }
                return Container();
              },
            ),
          ],
        ),
      ),
    );
  }
}
