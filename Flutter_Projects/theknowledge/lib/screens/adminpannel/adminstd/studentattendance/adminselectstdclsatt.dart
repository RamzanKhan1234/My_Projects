import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/apirepositry.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/customwidget/adminbtn.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/utills/utills.dart';

class AdminSelectStdClassAttendance extends StatelessWidget {
  final String? date;
  const AdminSelectStdClassAttendance({super.key, this.date});

  @override
  Widget build(BuildContext context) {
    String? selectedcls;
    // String selectedsub;
    var mHeight = MediaQuery.sizeOf(context).height * 1;
    var mWidth = MediaQuery.sizeOf(context).width * 1;
    return BlocProvider(
      create: (context) => AuthCubit(ApiRepository()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Admin Select Class Attendance'),
        ),
        body: Padding(
          padding: const EdgeInsets.only(left: 10, right: 10),
          child: SizedBox(
            height: mHeight * 1,
            width: mWidth * 1,
            child: Column(
              children: [
                Row(
                  children: [
                    BlocBuilder<AuthCubit, ApiState>(
                      builder: (context, state) {
                        if (state.isLoadingAdminViewAllStd) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        } else if (state.adminViewAllStdSubM != null) {
                          return Container(
                            height: mHeight * 0.4,
                            width: mWidth * 0.485,
                            decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 139, 218, 141),
                                borderRadius: BorderRadius.circular(15)),
                            child: ListView.builder(
                              itemCount: state.stdattuniquecls!.length,
                              itemBuilder: (context, index) {
                                return Column(
                                  children: [
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          left: 10, right: 10),
                                      child: InkWell(
                                        onTap: () {
                                          context
                                              .read<AuthCubit>()
                                              .adminViewStdSubByClsCubit(
                                                state.stdattuniquecls![index]
                                                    .toString(),
                                              );
                                          selectedcls = state
                                              .stdattuniquecls![index]
                                              .toString();
                                          print(selectedcls);
                                        },
                                        child: Container(
                                          height: mHeight * 0.06,
                                          width: double.infinity,
                                          color: Colors.blueAccent,
                                          child: Center(
                                            child: customText(
                                              context: context,
                                              text: state
                                                  .stdattuniquecls![index]
                                                  .toString(),
                                              fontSize: 20,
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
                          );
                        }
                        return InkWell(
                          onTap: () {
                            context
                                .read<AuthCubit>()
                                .adminViewAllStudSubCubit();
                          },
                          child: Container(
                            height: mHeight * 0.4,
                            width: mWidth * 0.485,
                            // width: double.infinity,
                            decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 139, 218, 141),
                                borderRadius: BorderRadius.circular(15)),
                          ),
                        );
                      },
                    ),
                    SizedBox(
                      width: mWidth * 0.01,
                    ),
                    BlocBuilder<AuthCubit, ApiState>(
                      builder: (context, state) {
                        if (state.isLoadingAdminViewStdSubByCls) {
                          print('hello');
                          return const Center(
                            child: Center(
                              child: CircularProgressIndicator(),
                            ),
                          );
                        } else if (state.adminViewStdSubByClsM != null) {
                          return Container(
                            height: mHeight * 0.4,
                            width: mWidth * 0.485,
                            decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 139, 218, 141),
                                borderRadius: BorderRadius.circular(15)),
                            child: ListView.builder(
                              itemCount: state.stdattuniquesub!.length,
                              itemBuilder: (context, index) {
                                return Column(
                                  children: [
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          left: 10, right: 10),
                                      child: InkWell(
                                        onTap: () {
                                          context
                                              .read<AuthCubit>()
                                              .adminViewStdSubByClsAndSubCubit(
                                                  selectedcls!,
                                                  state
                                                      .adminViewStdSubByClsM![
                                                          index]
                                                      .subject
                                                      .toString());
                                        },
                                        child: Container(
                                          height: mHeight * 0.06,
                                          width: double.infinity,
                                          color: Colors.blueAccent,
                                          child: Center(
                                            child: customText(
                                              context: context,
                                              text: state
                                                  .stdattuniquesub![index]
                                                  .toString(),
                                              fontSize: 20,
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
                          );
                        }
                        return Container(
                          height: mHeight * 0.4,
                          width: mWidth * 0.485,
                          decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 139, 218, 141),
                              borderRadius: BorderRadius.circular(15)),
                          child: Center(
                            child: customText(
                              context: context,
                              text: 'Select the class',
                              fontSize: 35,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
                SizedBox(
                  height: mHeight * 0.01,
                ),
                BlocBuilder<AuthCubit, ApiState>(
                  builder: (context, state) {
                    if (state.isLoadingAdminViewStdSubByClsAndSub) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    } else if (state.adminViewStdSubByClsAndSubM != null) {
                      return Column(
                        children: [
                          Container(
                            height: mHeight * 0.37,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.amber,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: ListView.builder(
                              itemCount:
                                  state.adminViewStdSubByClsAndSubM!.length,
                              itemBuilder: (context, index) {
                                var basevar =
                                    state.adminViewStdSubByClsAndSubM![index];
                                return Column(
                                  children: [
                                    SizedBox(
                                      height: mHeight * 0.02,
                                    ),
                                    Container(
                                      width: double.infinity,
                                      height: mHeight * 0.07,
                                      color: Colors.blue,
                                      child: Row(
                                        children: [
                                          SizedBox(
                                            width: mWidth * 0.01,
                                          ),
                                          Utils(context).scrollabletext(
                                            context,
                                            0.13,
                                            basevar.stdName,
                                            Colors.white,
                                          ),
                                          SizedBox(
                                            width: mWidth * 0.01,
                                          ),
                                          Utils(context).scrollabletext(
                                            context,
                                            0.13,
                                            basevar.subject,
                                            Colors.white,
                                          ),
                                          SizedBox(
                                            width: mWidth * 0.01,
                                          ),
                                          Utils(context).scrollabletext(
                                            context,
                                            0.13,
                                            basevar.rollNo,
                                            Colors.white,
                                          ),
                                          SizedBox(
                                            width: mWidth * 0.01,
                                          ),
                                          Utils(context).scrollabletext(
                                            context,
                                            0.06,
                                            '  ${basevar.clas}',
                                            Colors.white,
                                          ),
                                          const Spacer(),
                                          InkWell(
                                            onTap: () {
                                              print(state
                                                  .adminViewStdSubByClsAndSubM);
                                              print('hello');
                                              var basevar = state
                                                      .adminViewStdSubByClsAndSubM![
                                                  index];

                                              context
                                                  .read<AuthCubit>()
                                                  .adminToggledStdAttendanceList(
                                                    basevar.rollNo.toString(),
                                                    basevar.stdName.toString(),
                                                    basevar.clas.toString(),
                                                    basevar.subject.toString(),
                                                    'absent',
                                                    basevar.id.toString(),
                                                  );
                                            },
                                            child: adminbtn(
                                              context: context,
                                              text: 'absent',
                                              btnwidth: 0.15,
                                              btnheight: 0.05,
                                              btnclr: (state.stdidatt != null &&
                                                      state.stdattendacneatt !=
                                                          null &&
                                                      state.stdidatt!.contains(
                                                        state
                                                            .adminViewStdSubByClsAndSubM![
                                                                index]
                                                            .id
                                                            .toString(),
                                                      ) &&
                                                      state.stdattendacneatt![state
                                                              .stdidatt!
                                                              .indexOf(state
                                                                  .adminViewStdSubByClsAndSubM![
                                                                      index]
                                                                  .id
                                                                  .toString())] ==
                                                          'absent')
                                                  ? Colors.blue
                                                  : Colors.yellow,
                                            ),
                                          ),
                                          const SizedBox(
                                            width: 15,
                                          ),
                                          InkWell(
                                            onTap: () {
                                              var basevar = state
                                                      .adminViewStdSubByClsAndSubM![
                                                  index];
                                              context
                                                  .read<AuthCubit>()
                                                  .adminToggledStdAttendanceList(
                                                    basevar.rollNo.toString(),
                                                    basevar.stdName.toString(),
                                                    basevar.clas.toString(),
                                                    basevar.subject.toString(),
                                                    'present',
                                                    basevar.id.toString(),
                                                  );
                                            },
                                            child: adminbtn(
                                              context: context,
                                              text: 'present',
                                              btnwidth: 0.15,
                                              btnheight: 0.05,
                                              btnclr: (state.stdidatt != null &&
                                                      state.stdattendacneatt !=
                                                          null &&
                                                      state.stdidatt!.contains(
                                                        state
                                                            .adminViewStdSubByClsAndSubM![
                                                                index]
                                                            .id
                                                            .toString(),
                                                      ) &&
                                                      state.stdattendacneatt![state
                                                              .stdidatt!
                                                              .indexOf(state
                                                                  .adminViewStdSubByClsAndSubM![
                                                                      index]
                                                                  .id
                                                                  .toString())] ==
                                                          'present'
                                                  ? Colors.blue
                                                  : Colors.yellow),
                                            ),
                                          ),
                                          const SizedBox(
                                            width: 15,
                                          ),
                                          InkWell(
                                            onTap: () {
                                              var basevar = state
                                                      .adminViewStdSubByClsAndSubM![
                                                  index];
                                              context
                                                  .read<AuthCubit>()
                                                  .adminToggledStdAttendanceList(
                                                    basevar.rollNo.toString(),
                                                    basevar.stdName.toString(),
                                                    basevar.clas.toString(),
                                                    basevar.subject.toString(),
                                                    'leave',
                                                    basevar.id.toString(),
                                                  );
                                            },
                                            child: adminbtn(
                                              context: context,
                                              text: 'leave',
                                              btnwidth: 0.15,
                                              btnheight: 0.05,
                                              btnclr: (state.stdidatt != null &&
                                                      state.stdattendacneatt !=
                                                          null &&
                                                      state.stdidatt!.contains(
                                                        state
                                                            .adminViewStdSubByClsAndSubM![
                                                                index]
                                                            .id
                                                            .toString(),
                                                      ) &&
                                                      state.stdattendacneatt![state
                                                              .stdidatt!
                                                              .indexOf(state
                                                                  .adminViewStdSubByClsAndSubM![
                                                                      index]
                                                                  .id
                                                                  .toString())] ==
                                                          'leave'
                                                  ? Colors.blue
                                                  : Colors.yellow),
                                            ),
                                          ),
                                          SizedBox(
                                            width: mHeight * 0.01,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                          SizedBox(
                            height: mHeight * 0.01,
                          ),
                          BlocBuilder<AuthCubit, ApiState>(
                            builder: (context, state) {
                              if (state.adminViewStdSubByClsAndSubM!.length ==
                                  state.stdidatt?.length) {
                                return InkWell(
                                  onTap: () {
                                    context
                                        .read<AuthCubit>()
                                        .adminStoreStdAttendanceCubit(
                                            state.stdnameatt!.toList(),
                                            state.stdrollatt!.toList(),
                                            state.stdsubjectatt!.toList(),
                                            state.stdclassatt!.toList(),
                                            date.toString(),
                                            state.stdattendacneatt!.toList(),
                                            state.stdidatt!.toList());
                                  },
                                  child: BlocBuilder<AuthCubit, ApiState>(
                                    builder: (context, state) {
                                      if (state
                                          .isLoadingAdminStoreStdAttendance) {
                                        return adminbtn(
                                            context: context,
                                            btnwidth: 1,
                                            btnheight: 0.06,
                                            widget: const Center(
                                                child:
                                                    CircularProgressIndicator()));
                                      } else if (state
                                              .adminStoreStdAttendanceM !=
                                          null) {
                                        return adminbtn(
                                          context: context,
                                          text: 'Successfully Update',
                                          btnwidth: 1,
                                          btnheight: 0.06,
                                        );
                                      }
                                      return adminbtn(
                                        context: context,
                                        text: 'Submit',
                                        btnwidth: 1,
                                        btnheight: 0.06,
                                      );
                                    },
                                  ),
                                );
                              }
                              return adminbtn(
                                context: context,
                                text: 'Please Select All the Student',
                                btnwidth: 1,
                                btnheight: 0.06,
                              );
                            },
                          )
                        ],
                      );
                    }
                    return Container(
                      height: mHeight * 0.45,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.amber,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: customText(
                          context: context,
                          text: 'Please Select the Class And Subject',
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    );
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
