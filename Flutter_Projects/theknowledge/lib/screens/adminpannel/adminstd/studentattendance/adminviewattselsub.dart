import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/screens/adminpannel/adminstd/studentattendance/adminviwestdattbydcs.dart';
import 'package:theknowledge/apirepositry.dart';

class AdminSelectStudentSubjectViewAttendance extends StatelessWidget {
  final String? date;
  final String? cls;

  const AdminSelectStudentSubjectViewAttendance({
    super.key,
    this.cls,
    this.date,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(ApiRepository())
        ..adminViewStdAttSubByDCCubit(date.toString(), cls.toString()),
      child: AdminSelectStudentSubjectViewAttendanceBody(
        date: date,
        cls: cls,
      ),
    );
  }
}

class AdminSelectStudentSubjectViewAttendanceBody extends StatelessWidget {
  final String? date;
  final String? cls;

  const AdminSelectStudentSubjectViewAttendanceBody({
    super.key,
    this.cls,
    this.date,
  });

  @override
  Widget build(BuildContext context) {
    var mheight = MediaQuery.sizeOf(context).height * 1;
    var mWidth = MediaQuery.sizeOf(context).width * 1;

    return Scaffold(
      appBar: AppBar(
        title: const Text('View Subjects'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          BlocBuilder<AuthCubit, ApiState>(
            builder: (context, state) {
              if (state.isLoadingAdminviewStdAttSubByDCM) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              } else if (state.adminViewStdAttSubByDCM != null) {
                return Center(
                  child: Container(
                    height: mheight * 0.6,
                    width: mWidth * 0.7,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: const Color.fromARGB(255, 165, 160, 162),
                    ),
                    child: ListView.builder(
                      itemCount: state.stdviewuniquessubatt!.length,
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
                                        AdminViewStudentAttendanceByDateClassSubject(
                                      date: date,
                                      cls: cls,
                                      sub: state.stdviewuniquessubatt![index]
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
                                      text: state.stdviewuniquessubatt![index]
                                          .toString(),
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
                );
              } else if (state.adminViewStdAttSubByDCM == null) {
                return Center(
                  child: SizedBox(
                    height: mheight * 0.6,
                    width: mWidth * 0.7,
                    // color: const Color.fromARGB(255, 165, 160, 162),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: const Color.fromARGB(255, 220, 208, 222),
                      ),
                      child: Center(
                        child: customText(
                          context: context,
                          fontSize: 25,
                          text: 'No Subject Found',
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                );
              }
              return InkWell(
                onTap: () {
                  context.read<AuthCubit>().adminViewStdAttSubByDCCubit(
                      date.toString(), cls.toString());
                },
                child: const Text('Retry'),
              );
            },
          ),
        ],
      ),
    );
  }
}
