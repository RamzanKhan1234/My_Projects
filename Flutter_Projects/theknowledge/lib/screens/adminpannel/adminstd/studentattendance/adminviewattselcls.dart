import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/screens/adminpannel/adminstd/studentattendance/adminviewattselsub.dart';
import 'package:theknowledge/apirepositry.dart';

class AdminSelectClassViewSubject extends StatelessWidget {
  final String? date;
  const AdminSelectClassViewSubject({super.key, this.date});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          AuthCubit(ApiRepository())..adminViewAllStdAttendanceCubit(),
      child: AdminSelectClassViewSubjectBody(date: date),
    );
  }
}

class AdminSelectClassViewSubjectBody extends StatelessWidget {
  final String? date;
  const AdminSelectClassViewSubjectBody({super.key, this.date});

  @override
  Widget build(BuildContext context) {
    var mheight = MediaQuery.sizeOf(context).height * 1;
    var mWidth = MediaQuery.sizeOf(context).width * 1;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Select Class For View Attendance'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BlocBuilder<AuthCubit, ApiState>(
              builder: (context, state) {
                if (state.isLoadingAdminViewAllStdAttendance) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                } else if (state.adminViewAllStdAttendanceM != null) {
                  return Center(
                    child: Card(
                      elevation: 7,
                      child: Container(
                        height: mheight * 0.6,
                        width: mWidth * 0.7,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 165, 160, 162),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: ListView.builder(
                          itemCount: state.stdviewuniquesclsatt!.length,
                          itemBuilder: (context, index) {
                            return Column(
                              children: [
                                const SizedBox(height: 15),
                                InkWell(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            AdminSelectStudentSubjectViewAttendance(
                                          date: date,
                                          cls: state
                                              .stdviewuniquesclsatt![index]
                                              .toString(),
                                        ),
                                      ),
                                    );
                                  },
                                  child: Card(
                                    elevation: 7,
                                    child: Container(
                                      height: mheight * 0.08,
                                      width: mWidth * 0.4,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15),
                                        color: const Color.fromARGB(
                                            255, 220, 208, 222),
                                      ),
                                      child: Center(
                                        child: customText(
                                          context: context,
                                          fontSize: 20,
                                          text:
                                              'Class: ${state.stdviewuniquesclsatt![index].toString()}',
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                  );
                }
                return InkWell(
                  onTap: () {
                    context.read<AuthCubit>().adminViewAllStdAttendanceCubit();
                  },
                  child: const Text('Fetch Data'),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
