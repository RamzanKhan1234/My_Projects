// ignore: duplicate_ignore
// ignore: file_names
// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/apirepositry.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/customwidget/adminbtn.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/utills/utills.dart';

class AdminViewTeachAttendanceByDate extends StatelessWidget {
  final String? date;
  const AdminViewTeachAttendanceByDate({super.key, this.date});

  @override
  Widget build(BuildContext context) {
    final mHeight = MediaQuery.sizeOf(context).height * 1;
    final mWidth = MediaQuery.sizeOf(context).width * 1;
    return BlocProvider(
      create: (context) => AuthCubit(ApiRepository()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Admin View Teacher Attendance By Date"),
          centerTitle: true,
        ),
        body: Column(
          children: [
            Container(
              height: mHeight * 0.1,
              width: double.infinity,
              color: Colors.amber,
              child: Row(
                children: [
                  SizedBox(
                    width: mWidth * 0.01,
                  ),
                  customText(
                    context: context,
                    text: 'name',
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(
                    width: mWidth * 0.03,
                  ),
                  customText(
                    context: context,
                    text: 'Attendance',
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(
                    width: mWidth * 0.03,
                  ),
                  customText(
                    context: context,
                    text: 'TeacherId',
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(
                    width: mWidth * 0.03,
                  ),
                  customText(
                    context: context,
                    text: 'Date',
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                  const Spacer(),
                  adminbtn(
                    context: context,
                    text: 'Edit',
                    btnwidth: 0.07,
                  ),
                  SizedBox(
                    width: mWidth * 0.01,
                  )
                ],
              ),
            ),
            Container(
              height: mHeight * 0.7,
              width: double.infinity,
              color: const Color.fromARGB(255, 199, 204, 209),
              child: BlocBuilder<AuthCubit, ApiState>(
                builder: (context, state) {
                  if (state.isLoadingAdminViewTeacherAttendanceByDate) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  } else if (state.adminViewTeacherAttendanceByDate != null &&
                      state.adminViewTeacherAttendanceByDate!.data != null) {
                    return Container(
                      height: mHeight * 0.5,
                      width: double.infinity,
                      color: const Color.fromARGB(255, 199, 204, 209),
                      child: ListView.builder(
                          itemCount: state
                              .adminViewTeacherAttendanceByDate!.data!.length,
                          itemBuilder: (context, index) {
                            return Column(
                              children: [
                                const SizedBox(
                                  height: 10,
                                ),
                                Container(
                                  color: Colors.blue,
                                  child: Row(
                                    children: [
                                      SizedBox(
                                        height: mHeight * 0.06,
                                      ),
                                      Utils(context).scrollabletext(
                                          context,
                                          0.15,
                                          state
                                              .adminViewTeacherAttendanceByDate!
                                              .data![index]
                                              .teacherid
                                              .toString(),
                                          Colors.black),
                                      SizedBox(
                                        width: mWidth * 0.02,
                                      ),
                                      SizedBox(
                                        height: mHeight * 0.06,
                                      ),
                                      Utils(context).scrollabletext(
                                          context,
                                          0.15,
                                          state
                                              .adminViewTeacherAttendanceByDate!
                                              .data![index]
                                              .attendance
                                              .toString(),
                                          Colors.black),
                                      SizedBox(
                                        height: mHeight * 0.06,
                                      ),
                                      SizedBox(
                                        width: mWidth * 0.07,
                                      ),
                                      Utils(context).scrollabletext(
                                          context,
                                          0.15,
                                          state
                                              .adminViewTeacherAttendanceByDate!
                                              .data![index]
                                              .teacherid
                                              .toString(),
                                          Colors.black),

                                      SizedBox(
                                        height: mHeight * 0.06,
                                      ),
                                      SizedBox(
                                        width: mWidth * 0.05,
                                      ),
                                      Utils(context).scrollabletext(
                                        context,
                                        0.15,
                                        state.adminViewTeacherAttendanceByDate!
                                            .data![index].date
                                            .toString(),
                                        Colors.black,
                                      ),
                                      const Spacer(),
                                      InkWell(
                                        onTap: () {
                                          showDialog(
                                            context: context,
                                            builder: (BuildContext context) {
                                              return AlertDialog(
                                                title: const Text(
                                                    "Select Attendance Status"),
                                                content: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    ListTile(
                                                      title:
                                                          const Text("Present"),
                                                      onTap: () {
                                                        Navigator.of(context)
                                                            .pop(); // Close the dialog
                                                        ApiRepository()
                                                            .adminUpdateTeachAttFn(
                                                                '24', 'absent');
                                                      },
                                                    ),
                                                    ListTile(
                                                      title:
                                                          const Text("Absent"),
                                                      onTap: () {
                                                        Navigator.of(context)
                                                            .pop(); // Close the dialog
                                                        // Handle "Absent" selection
                                                      },
                                                    ),
                                                    ListTile(
                                                      title:
                                                          const Text("Leave"),
                                                      onTap: () {
                                                        Navigator.of(context)
                                                            .pop(); // Close the dialog
                                                        // Handle "Leave" selection
                                                      },
                                                    ),
                                                  ],
                                                ),
                                                actions: [
                                                  TextButton(
                                                    onPressed: () {
                                                      Navigator.of(context)
                                                          .pop(); // Close the dialog
                                                    },
                                                    child: const Text("Cancel"),
                                                  ),
                                                ],
                                              );
                                            },
                                          );
                                        },
                                        child: const Icon(
                                          Icons.edit,
                                        ),
                                      ),
                                      SizedBox(
                                        width: mWidth * 0.02,
                                      )
                                      // customText(
                                      //     context: context,
                                      //     text: state
                                      //         .adminViewTeacherAttendanceByDate!
                                      //         .data![index]
                                      //         .teacherid),

                                      // Text(
                                      //   state.adminViewTeacherAttendanceByDate!
                                      //       .data![index].date
                                      //       .toString(),
                                      // ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          }),
                    );
                  }
                  return InkWell(
                    onTap: () {
                      context
                          .read<AuthCubit>()
                          .adminViewTeacherAttendanceByDateCubit(
                              date.toString());
                    },
                    child: const Text('chek this value'),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  void showAttendanceDialog(BuildContext context) {}
}
