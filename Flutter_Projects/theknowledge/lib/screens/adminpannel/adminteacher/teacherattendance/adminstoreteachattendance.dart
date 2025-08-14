import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/customwidget/adminbtn.dart';
import 'package:theknowledge/customwidget/custombutton.dart';
import 'package:theknowledge/customwidget/customtext.dart';

class AdminStoreTeacherAttendance extends StatelessWidget {
  const AdminStoreTeacherAttendance({super.key});

  @override
  Widget build(BuildContext context) {
    final mHeight = MediaQuery.sizeOf(context).height * 1;
    final mWidth = MediaQuery.sizeOf(context).width * 1;
    return BlocBuilder<AuthCubit, ApiState>(
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: Text('Teacher Attendance'),
          ),
          body: Container(
            height: mHeight,
            width: mWidth,
            child: Column(
              children: [
                BlocBuilder<AuthCubit, ApiState>(
                  builder: (context, state) {
                    if (state.adminViewTeacherDetM != null) {
                      return Container(
                        height: 600,
                        child: ListView.builder(
                          itemCount: state.adminViewTeacherDetM!.length,
                          itemBuilder: (context, index) {
                            return Column(
                              children: [
                                SizedBox(
                                  height: 15,
                                ),
                                Container(
                                  color: Colors.blue,
                                  height: mHeight * 0.1,
                                  width: mWidth,
                                  child: Row(
                                    children: [
                                      SizedBox(
                                        width: 15,
                                      ),
                                      customText(
                                        context: context,
                                        text:
                                            '${state.adminViewTeacherDetM![index].userId}',
                                      ),
                                      SizedBox(
                                        width: 15,
                                      ),
                                      InkWell(
                                        onTap: () {},
                                        child: adminbtn(
                                          context: context,
                                          text: 'absent',
                                          btnwidth: 0.15,
                                          btnheight: 0.05,
                                          btnclr: Colors.yellow,
                                        ),
                                      ),
                                      SizedBox(
                                        width: 15,
                                      ),
                                      adminbtn(
                                        context: context,
                                        text: 'present',
                                        btnwidth: 0.15,
                                        btnheight: 0.05,
                                        btnclr: Colors.yellow,
                                      ),
                                      SizedBox(
                                        width: 15,
                                      ),
                                      adminbtn(
                                        context: context,
                                        text: 'leave',
                                        btnwidth: 0.15,
                                        btnheight: 0.05,
                                        btnclr: Colors.yellow,
                                      ),
                                    ],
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
                        context.read<AuthCubit>().adminViewTeacherDetCubit();
                      },
                      child: Container(
                        height: 100,
                        width: 100,
                        color: Colors.grey,
                        child: Text('check this value'),
                      ),
                    );
                  },
                )
              ],
            ),
          ),
        );
      },
    );
  }
}
