// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/screens/adminpannel/adminteacher/teacherattendance/adminviewteachattii.dart';

class AdminViewteacherAttendanceI extends StatelessWidget {
  const AdminViewteacherAttendanceI({super.key});

  @override
  Widget build(BuildContext context) {
    final mHeight = MediaQuery.sizeOf(context).height * 1;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Date'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          BlocBuilder<AuthCubit, ApiState>(
            builder: (context, state) {
              if (state.isLoadingAdminViewTeacherAttendance) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              } else if (state.adminViewTeacherAttendanceM != null) {
                return Container(
                  height: mHeight * 0.6,
                  width: double.infinity,
                  color: const Color.fromARGB(255, 235, 214, 221),
                  child: ListView.builder(
                    itemCount: state.uniqueDatesTatt!.length,
                    itemBuilder: (context, index) {
                      return Column(
                        children: [
                          SizedBox(
                            height: mHeight * 0.05,
                          ),
                          InkWell(
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) =>
                                          AdminViewTeachAttendanceByDate(
                                            date: state.uniqueDatesTatt![index]
                                                .toString(),
                                          )));
                            },
                            child: Container(
                              height: mHeight * 0.07,
                              width: double.infinity,
                              color: const Color.fromARGB(255, 177, 155, 180),
                              child: Center(
                                child: customText(
                                  context: context,
                                  text: state.uniqueDatesTatt![index],
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                );
              }
              return InkWell(
                onTap: () {
                  context
                      .read<AuthCubit>()
                      .adminViewTeacherAttendanceDateCubit();
                },
                child: customText(
                  context: context,
                  text: 'text',
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
