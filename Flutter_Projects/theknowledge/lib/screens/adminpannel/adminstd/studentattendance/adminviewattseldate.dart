import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/apirepositry.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/screens/adminpannel/adminstd/studentattendance/adminviewattselcls.dart';

class AdminViewAttendanceSelDate extends StatelessWidget {
  const AdminViewAttendanceSelDate({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          AuthCubit(ApiRepository())..adminViewAllStdAttendanceCubit(),
      child: const AdminViewAttendanceSelDateBody(),
    );
  }
}

class AdminViewAttendanceSelDateBody extends StatelessWidget {
  const AdminViewAttendanceSelDateBody({super.key});

  @override
  Widget build(BuildContext context) {
    var mheight = MediaQuery.sizeOf(context).height;
    var mWidth = MediaQuery.sizeOf(context).width;
    String? selectedDate;

    return Scaffold(
      appBar: AppBar(
        title:
            const Text('Admin Select Date, Class And Subject View Attendance'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SizedBox(
          height: mheight,
          width: mWidth,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  BlocBuilder<AuthCubit, ApiState>(
                    builder: (context, state) {
                      if (state.isLoadingAdminViewAllStdAttendance) {
                        return const CircularProgressIndicator();
                      } else if (state.adminViewAllStdAttendanceM != null) {
                        return Card(
                          elevation: 7,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Container(
                            height: mheight * 0.6,
                            width: mWidth * 0.7,
                            decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 236, 211, 228),
                                borderRadius: BorderRadius.circular(10)),
                            child: ListView.builder(
                              itemCount: state.stdviewuniquesdateatt!.length,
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
                                                AdminSelectClassViewSubject(
                                              date: state
                                                  .stdviewuniquesdateatt![index]
                                                  .toString(),
                                            ),
                                          ),
                                        );
                                      },
                                      child: Card(
                                        elevation: 7,
                                        child: Container(
                                          height: mheight * 0.08,
                                          width: mWidth * 0.3,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(15),
                                            color: const Color.fromARGB(
                                                255, 28, 208, 136),
                                          ),
                                          child: Center(
                                            child: customText(
                                              context: context,
                                              fontSize: 22,
                                              text: state
                                                  .stdviewuniquesdateatt![index]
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
                      }
                      return InkWell(
                        onTap: () {
                          context
                              .read<AuthCubit>()
                              .adminViewAllStdAttendanceCubit();
                        },
                        child: const Text('Fetch Data'),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
