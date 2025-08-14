import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/customwidget/adminbtn.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/apirepositry.dart';
import 'package:theknowledge/utills/utills.dart';

class AdminViewStudentAttendanceByDateClassSubject extends StatelessWidget {
  final String? date;
  final String? cls;
  final String? sub;

  const AdminViewStudentAttendanceByDateClassSubject({
    super.key,
    this.date,
    this.cls,
    this.sub,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(ApiRepository())
        ..adminViewStdAttSubByDCSCubit(
          date.toString(),
          cls.toString(),
          sub.toString(),
        ),
      child: AdminViewStudentAttendanceByDateClassSubjectBody(
        date: date,
        cls: cls,
        sub: sub,
      ),
    );
  }
}

class AdminViewStudentAttendanceByDateClassSubjectBody extends StatelessWidget {
  final String? date;
  final String? cls;
  final String? sub;

  const AdminViewStudentAttendanceByDateClassSubjectBody({
    super.key,
    this.date,
    this.cls,
    this.sub,
  });

  @override
  Widget build(BuildContext context) {
    var mHeight = MediaQuery.sizeOf(context).height * 1;
    var mWidth = MediaQuery.sizeOf(context).width * 1;

    return Scaffold(
      appBar: AppBar(
        title: const Text('View Attendance'),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: mHeight * 0.1,
            width: double.infinity,
            color: Colors.purple,
            child: Row(
              children: [
                SizedBox(
                  width: mWidth * 0.01,
                ),
                customText(
                  context: context,
                  text: 'Std Name',
                  textclr: Colors.white,
                  fontSize: 20,
                ),
                SizedBox(
                  width: mWidth * 0.014,
                ),
                customText(
                  context: context,
                  text: 'Std Roll',
                  textclr: Colors.white,
                  fontSize: 20,
                ),
                SizedBox(
                  width: mWidth * 0.014,
                ),
                customText(
                  context: context,
                  text: 'Std Subject',
                  textclr: Colors.white,
                  fontSize: 20,
                ),
                SizedBox(
                  width: mWidth * 0.014,
                ),
                customText(
                  context: context,
                  text: 'Std Class',
                  textclr: Colors.white,
                  fontSize: 20,
                ),
                SizedBox(
                  width: mWidth * 0.014,
                ),
                customText(
                  context: context,
                  text: 'Att Date',
                  textclr: Colors.white,
                  fontSize: 20,
                ),
                SizedBox(
                  width: mWidth * 0.052,
                ),
                customText(
                  context: context,
                  text: 'Att Status',
                  textclr: Colors.white,
                  fontSize: 20,
                ),
                const Spacer(),
                adminbtn(
                  context: context,
                  text: 'edit',
                  btnwidth: 0.06,
                ),
                SizedBox(
                  width: mWidth * 0.023,
                ),
                adminbtn(
                  context: context,
                  text: 'delete',
                  btnwidth: 0.08,
                ),
                SizedBox(
                  width: mWidth * 0.01,
                ),
              ],
            ),
          ),
          BlocBuilder<AuthCubit, ApiState>(
            builder: (context, state) {
              if (state.isLoadingAdminviewStdAttSubByDCSM) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              } else if (state.adminViewStdAttSubByDCSM != null) {
                return Container(
                  height: mHeight * 0.75,
                  width: mWidth * double.infinity,
                  color: const Color.fromARGB(255, 165, 160, 162),
                  child: ListView.builder(
                    itemCount: state.adminViewStdAttSubByDCSM!.length,
                    itemBuilder: (context, index) {
                      return Column(
                        children: [
                          const SizedBox(height: 15),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              height: mHeight * 0.07,
                              width: double.infinity,
                              color: Colors.green,
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: mWidth * 0.01,
                                  ),
                                  Utils(context).scrollabletext(
                                    context,
                                    0.14,
                                    state.adminViewStdAttSubByDCSM![index]
                                        .stdName
                                        .toString(),
                                    Colors.black,
                                  ),
                                  SizedBox(
                                    width: mWidth * 0.01,
                                  ),
                                  Utils(context).scrollabletext(
                                    context,
                                    0.14,
                                    state
                                        .adminViewStdAttSubByDCSM![index].rollNo
                                        .toString(),
                                    const Color.fromRGBO(0, 0, 0, 1),
                                  ),
                                  SizedBox(
                                    width: mWidth * 0.01,
                                  ),
                                  Utils(context).scrollabletext(
                                    context,
                                    0.14,
                                    state.adminViewStdAttSubByDCSM![index]
                                        .subject
                                        .toString(),
                                    Colors.black,
                                  ),
                                  SizedBox(
                                    width: mWidth * 0.05,
                                  ),
                                  Utils(context).scrollabletext(
                                    context,
                                    0.05,
                                    state.adminViewStdAttSubByDCSM![index].clas
                                        .toString(),
                                    Colors.black,
                                  ),
                                  SizedBox(
                                    width: mWidth * 0.05,
                                  ),
                                  Utils(context).scrollabletext(
                                    context,
                                    0.18,
                                    state.adminViewStdAttSubByDCSM![index].date
                                        .toString(),
                                    Colors.black,
                                  ),
                                  SizedBox(
                                    width: mWidth * 0.02,
                                  ),
                                  Utils(context).scrollabletext(
                                    context,
                                    0.13,
                                    state.adminViewStdAttSubByDCSM![index]
                                        .attendance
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
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                ListTile(
                                                  title: const Text("Present"),
                                                  onTap: () {
                                                    Navigator.of(context)
                                                        .pop(); // Close the dialog
                                                    context
                                                        .read<AuthCubit>()
                                                        .adminUpdateStdAttByIdCubit(
                                                            state
                                                                .adminViewStdAttSubByDCSM![
                                                                    index]
                                                                .id
                                                                .toString(),
                                                            'present');
                                                  },
                                                ),
                                                ListTile(
                                                  title: const Text("Absent"),
                                                  onTap: () {
                                                    Navigator.of(context)
                                                        .pop(); // Close the dialog
                                                    // Handle "Absent" selection
                                                    context
                                                        .read<AuthCubit>()
                                                        .adminUpdateStdAttByIdCubit(
                                                            state
                                                                .adminViewStdAttSubByDCSM![
                                                                    index]
                                                                .id
                                                                .toString(),
                                                            'absent');
                                                  },
                                                ),
                                                ListTile(
                                                  title: const Text("Leave"),
                                                  onTap: () {
                                                    Navigator.of(context)
                                                        .pop(); // Close the dialog
                                                    // Handle "Leave" selection
                                                    context
                                                        .read<AuthCubit>()
                                                        .adminUpdateStdAttByIdCubit(
                                                            state
                                                                .adminViewStdAttSubByDCSM![
                                                                    index]
                                                                .id
                                                                .toString(),
                                                            'leave');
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
                                    width: mWidth * 0.065,
                                  ),
                                  BlocBuilder<AuthCubit, ApiState>(
                                    builder: (context, state) {
                                      if (state
                                              .adminDeleteStdAttByIdM?.deletedId
                                              .toString() ==
                                          state.adminViewStdAttSubByDCSM![index]
                                              .id
                                              .toString()) {
                                        return const Text('deleted');
                                      }
                                      return InkWell(
                                        onTap: () {
                                          context
                                              .read<AuthCubit>()
                                              .adminDeleteStdAttByIdCubit(state
                                                  .adminViewStdAttSubByDCSM![
                                                      index]
                                                  .id
                                                  .toString());
                                        },
                                        child: const Icon(
                                          Icons.delete,
                                        ),
                                      );
                                    },
                                  ),
                                  SizedBox(
                                    width: mWidth * 0.035,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                );
              } else if (state.adminViewStdAttSubByDCSM == null) {
                return Container(
                  height: mHeight * 0.4,
                  width: mWidth * 0.4,
                  color: const Color.fromARGB(255, 165, 160, 162),
                  child: const Text('No Result Found'),
                );
              }
              return InkWell(
                onTap: () {
                  context.read<AuthCubit>().adminViewStdAttSubByDCSCubit(
                      date.toString(), cls.toString(), sub.toString());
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
