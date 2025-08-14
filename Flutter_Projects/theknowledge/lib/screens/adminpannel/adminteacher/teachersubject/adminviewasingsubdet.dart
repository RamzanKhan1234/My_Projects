import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/apirepositry.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/customwidget/adminbtn.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/utills/utills.dart';

class AdminViewAssingeSubDet extends StatelessWidget {
  final String? name;
  final String? teacherid;
  const AdminViewAssingeSubDet({super.key, this.name, this.teacherid});

  @override
  Widget build(BuildContext context) {
    var mheight = MediaQuery.sizeOf(context).height * 1;
    var mwidht = MediaQuery.sizeOf(context).width * 1;
    print(name);
    print(teacherid);
    // String name1 = 'ahmed';
    // String teacherid1 = '12';
    return BlocProvider(
      create: (context) {
        // Create the AuthCubit
        final authCubit = AuthCubit(ApiRepository());
        WidgetsBinding.instance.addPostFrameCallback((_) {
          context
              .read<AuthCubit>()
              .adminViewAssigneTeachSubCubit(teacherid.toString());
          print('hello pk');
        });
        return authCubit;
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Teacher Assinged Subject Details'),
          centerTitle: true,
        ),
        body: SizedBox(
          height: mheight,
          width: mwidht,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: BlocBuilder<AuthCubit, ApiState>(
              builder: (context, state) {
                return Column(
                  children: [
                    Container(
                      height: mheight * 0.43,
                      width: double.infinity,
                      color: Colors.grey,
                      child: Column(
                        children: [
                          SizedBox(
                            height: mheight * 0.02,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                              left: 10,
                              right: 10,
                            ),
                            child: Container(
                              height: mheight * 0.09,
                              width: double.infinity,
                              color: Colors.pink,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    width: mwidht * 0.02,
                                  ),
                                  customText(
                                    context: context,
                                    text: 'Class :',
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    textclr: Colors.white,
                                  ),
                                  const Spacer(),
                                  SizedBox(
                                    height: mheight * 0.08,
                                    width: mwidht * 0.6,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        SizedBox(
                                          height: mheight * 0.06,
                                          width: mwidht * 0.6,
                                          child: ListView.builder(
                                            scrollDirection: Axis.horizontal,
                                            itemCount: 10,
                                            itemBuilder: (context, index) {
                                              return Row(
                                                children: [
                                                  SizedBox(
                                                    width: mheight * 0.01,
                                                  ),
                                                  InkWell(
                                                    onTap: () {
                                                      context
                                                          .read<AuthCubit>()
                                                          .adminViewSubjectCubit(
                                                              '${index + 1}');
                                                      context
                                                          .read<AuthCubit>()
                                                          .sltclsaignteachsub(
                                                              '${index + 1}');
                                                    },
                                                    child: BlocBuilder<
                                                        AuthCubit, ApiState>(
                                                      builder:
                                                          (context, state) {
                                                        return adminbtn(
                                                          context: context,
                                                          text:
                                                              ("class ${index + 1}")
                                                                  .toString(),
                                                          btnwidth: 0.1,
                                                          btnheight: 0.06,
                                                          btnclr: state
                                                                      .selectclsassignteachersub ==
                                                                  (index + 1)
                                                                      .toString()
                                                              ? Colors.green
                                                              : Colors.blue,
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                ],
                                              );
                                            },
                                          ),
                                        )
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                          SizedBox(
                            height: mheight * 0.02,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                              left: 10,
                              right: 10,
                            ),
                            child: Container(
                              height: mheight * 0.09,
                              width: double.infinity,
                              color: Colors.pink,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    width: mwidht * 0.02,
                                  ),
                                  customText(
                                    context: context,
                                    text: 'Subjects :',
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    textclr: Colors.white,
                                  ),
                                  const Spacer(),
                                  SizedBox(
                                    height: mheight * 0.09,
                                    width: mwidht * 0.6,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        BlocBuilder<AuthCubit, ApiState>(
                                          builder: (context, state) {
                                            if (state
                                                .isLoadingAdminViewSubject) {
                                              return const SizedBox(
                                                height: 20,
                                                width: 20,
                                                // height: mheight * 0.06,
                                                // width: mwidht * 0.6,
                                                child: Center(
                                                  child:
                                                      CircularProgressIndicator(
                                                    color: Colors.yellow,
                                                  ),
                                                ),
                                              );
                                            } else if (state.adminViewSubjectM
                                                    ?.subjects !=
                                                null) {
                                              return SizedBox(
                                                height: mheight * 0.1,
                                                width: mwidht * 0.6,
                                                child: ListView.builder(
                                                  scrollDirection:
                                                      Axis.horizontal,
                                                  itemCount: state
                                                      .adminViewSubjectM!
                                                      .subjects!
                                                      .length,
                                                  itemBuilder:
                                                      (context, index) {
                                                    return Row(
                                                      children: [
                                                        SizedBox(
                                                          width: mheight * 0.01,
                                                        ),
                                                        InkWell(
                                                          onTap: () {
                                                            print(
                                                                '${state.assignKeys}${state.assignClassSubjectMap}');
                                                            context
                                                                .read<
                                                                    AuthCubit>()
                                                                .listAssignteacherclsandsubmt(
                                                                  state
                                                                      .adminViewSubjectM!
                                                                      .subjects![
                                                                          index]
                                                                      .clas,
                                                                  state
                                                                      .adminViewSubjectM!
                                                                      .subjects![
                                                                          index]
                                                                      .subjects,
                                                                );
                                                          },
                                                          child: Container(
                                                            child: adminbtn(
                                                              context: context,
                                                              btnheight: 0.06,
                                                              btnwidth: 0.2,
                                                              text: state
                                                                  .adminViewSubjectM!
                                                                  .subjects![
                                                                      index]
                                                                  .subjects,
                                                              // Color logic based on matching class-subject pair
                                                              btnclr: (state
                                                                              .assignteachercls !=
                                                                          null &&
                                                                      state.assignteachersub !=
                                                                          null &&
                                                                      state
                                                                          .assignteachercls!
                                                                          .asMap()
                                                                          .entries
                                                                          .any((entry) =>
                                                                              entry.value == state.adminViewSubjectM!.subjects![index].clas &&
                                                                              state.assignteachersub![entry.key] == state.adminViewSubjectM!.subjects![index].subjects))
                                                                  ? Colors.white // Selected color
                                                                  : Colors.green, // Default color
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    );
                                                  },
                                                ),
                                              );
                                            } else if (state.adminViewSubjectM
                                                    ?.message !=
                                                null) {
                                              return SizedBox(
                                                height: mheight * 0.06,
                                                width: mwidht * 0.6,
                                                child: Center(
                                                  child: customText(
                                                      context: context,
                                                      text: 'No Subject found'),
                                                ),
                                              );
                                            }
                                            return SizedBox(
                                              height: mheight * 0.06,
                                              width: mwidht * 0.6,
                                              child: Center(
                                                child: customText(
                                                    context: context,
                                                    text:
                                                        'Please Select class'),
                                              ),
                                            );
                                          },
                                        )
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                          const Spacer(),
                          // InkWell(
                          //   onTap: () {
                          //     // ApiRepository().adminAssigneTeachSubfn();
                          //   },
                          //   child: Container(
                          //     color: Colors.pink,
                          //     height: 20,
                          //     width: 20,
                          //   ),
                          // ),
                          Container(
                            color: const Color.fromARGB(255, 209, 227, 235),
                            height: mheight * 0.1,
                            width: mwidht * 1,
                            child: Center(
                              child: Row(
                                children: [
                                  customText(
                                    context: context,
                                    text: 'Detials :',
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  SizedBox(
                                    width: mwidht * 0.01,
                                  ),
                                  Container(
                                      height: mheight * 0.07,
                                      width: mwidht * 0.80,
                                      decoration: BoxDecoration(
                                        color: Colors.amber,
                                        borderRadius: BorderRadius.circular(30),
                                      ),
                                      child: BlocBuilder<AuthCubit, ApiState>(
                                        builder: (context, state) {
                                          if (state.assignteachercls != null &&
                                              state.assignteachercls!
                                                  .isNotEmpty) {
                                            return Center(
                                              child: SingleChildScrollView(
                                                scrollDirection:
                                                    Axis.horizontal,
                                                child: SizedBox(
                                                  height: mheight * 0.065,
                                                  width: mwidht * 0.75,
                                                  child: ListView.builder(
                                                      shrinkWrap: true,
                                                      scrollDirection:
                                                          Axis.horizontal,
                                                      itemCount: state
                                                          .assignteachersub!
                                                          .length,
                                                      itemBuilder:
                                                          (context, index) {
                                                        return Row(
                                                          children: [
                                                            const SizedBox(
                                                              width: 20,
                                                            ),
                                                            Center(
                                                              child: Container(
                                                                height:
                                                                    mheight *
                                                                        0.04,
                                                                width: mwidht *
                                                                    0.25,
                                                                decoration: BoxDecoration(
                                                                    color: Colors
                                                                        .blue,
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            10)),
                                                                child: Center(
                                                                  child:
                                                                      customText(
                                                                    context:
                                                                        context,
                                                                    text:
                                                                        '  class:  class${state.assignteachercls![index]}  subject:  ${state.assignteachersub![index]}',
                                                                    textclr: Colors
                                                                        .white,
                                                                  ),
                                                                ),
                                                              ),
                                                            )
                                                          ],
                                                        );
                                                      }),
                                                ),
                                              ),
                                            );
                                          } else if (state.successmsg != null) {
                                            print(state.successmsg);
                                            return const Center(
                                              child: Text(
                                                  'data send successfully'),
                                            );
                                          }
                                          return const Center(
                                            child: Text('No sujbect selected'),
                                          );
                                        },
                                      )),
                                  SizedBox(
                                    width: mwidht * 0.02,
                                  ),
                                  BlocBuilder<AuthCubit, ApiState>(
                                    builder: (context, state) {
                                      if (state.assignteachersub != null) {
                                        return InkWell(
                                          onTap: () {
                                            context
                                                .read<AuthCubit>()
                                                .adminAssignTeacherClsAndSubCubit(
                                                  state.assignteachercls,
                                                  state.assignteachersub,
                                                  name,
                                                  teacherid,
                                                );
                                          },
                                          child:
                                              BlocBuilder<AuthCubit, ApiState>(
                                            builder: (context, state) {
                                              if (state
                                                  .isLoadingAdminAssigneteachersub) {
                                                return const SizedBox(
                                                  height: 20,
                                                  width: 20,
                                                  child: Center(
                                                    child:
                                                        CircularProgressIndicator(),
                                                  ),
                                                );
                                              } else if (state
                                                          .assignteachersub !=
                                                      null &&
                                                  state.adminAssigneTeachSubM ==
                                                      null) {
                                                return const Icon(
                                                  Icons.send,
                                                  size: 40,
                                                  color: Colors.pink,
                                                );
                                              }
                                              // else if (state.assignteachersub!
                                              //         .isNotEmpty &&
                                              //     state.adminAssigneTeachSubM ==
                                              //         null) {
                                              //   return Icon(
                                              //     Icons.send,
                                              //     size: 40,
                                              //     color: Colors.pink,
                                              //   );
                                              // }
                                              return const Icon(
                                                Icons.send,
                                                size: 40,
                                                color: Colors.yellow,
                                              );
                                            },
                                          ),
                                        );
                                      }
                                      return const InkWell(
                                        // onTap: () {
                                        //   context
                                        //       .read<AuthCubit>()
                                        //       .adminAssignTeacherClsAndSubCubit(
                                        //         state.assignteachercls,
                                        //         state.assignteachersub,
                                        //         name1,
                                        //         teacherid1,
                                        //       );
                                        // },
                                        child: Icon(
                                          Icons.send,
                                          size: 40,
                                          color: Color.fromARGB(
                                              255, 200, 197, 187),
                                        ),
                                      );
                                    },
                                  )
                                ],
                              ),
                            ),
                          ),
                          SizedBox(
                            height: mheight * 0.01,
                          )
                        ],
                      ),
                    ),
                    const Spacer(),
                    Container(
                      height: mheight * 0.4,
                      width: double.infinity,
                      color: Colors.blue,
                      child: Container(
                        child: BlocBuilder<AuthCubit, ApiState>(
                          builder: (context, state) {
                            // Loading State
                            // Data Available State
                            if (state.adminViewAssigneTeachSubM != null) {
                              print('objective');
                              return ListView.builder(
                                itemCount: state.adminViewAssigneTeachSubM!
                                    .assignedSubjects!.length,
                                itemBuilder: (context, index) {
                                  // Display each assigned subject in the list
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 5),
                                    child: Container(
                                      height: mheight * 0.1,
                                      color: Colors.brown,
                                      child: Row(
                                        children: [
                                          SizedBox(width: mwidht * 0.02),
                                          Utils(context).scrollabletext(
                                            context,
                                            0.2,
                                            state
                                                .adminViewAssigneTeachSubM!
                                                .assignedSubjects![index]
                                                .teachername,
                                            Colors.white,
                                          ),
                                          SizedBox(width: mwidht * 0.02),
                                          Utils(context).scrollabletext(
                                            context,
                                            0.1,
                                            state
                                                .adminViewAssigneTeachSubM!
                                                .assignedSubjects![index]
                                                .teacherid,
                                            Colors.white,
                                          ),
                                          SizedBox(width: mwidht * 0.02),
                                          Utils(context).scrollabletext(
                                            context,
                                            0.15,
                                            'class ${state.adminViewAssigneTeachSubM!.assignedSubjects?[index].clas}',
                                            Colors.white,
                                          ),
                                          SizedBox(width: mwidht * 0.02),
                                          Utils(context).scrollabletext(
                                            context,
                                            0.15,
                                            state
                                                .adminViewAssigneTeachSubM!
                                                .assignedSubjects![index]
                                                .subject,
                                            Colors.white,
                                          ),
                                          const Spacer(),
                                          const Icon(Icons.edit),
                                          SizedBox(width: mwidht * 0.07),
                                          InkWell(
                                            onTap: () {
                                              // Perform delete action
                                              context
                                                  .read<AuthCubit>()
                                                  .adminDeleteAssingeTeachSubCubit(
                                                    state
                                                        .adminViewAssigneTeachSubM!
                                                        .assignedSubjects![
                                                            index]
                                                        .id
                                                        .toString(),
                                                  );
                                              // Refresh the assigned subjects
                                              context
                                                  .read<AuthCubit>()
                                                  .adminViewAssigneTeachSubCubit(
                                                    teacherid.toString(),
                                                  );
                                            },
                                            child: const Icon(Icons.delete),
                                          ),
                                          SizedBox(width: mwidht * 0.02),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              );
                            }
                            // No Data State
                            else {
                              print(
                                  'this is for checking prupos ${state.adminViewAssigneTeachSubM?.assignedSubjects.toString()}');
                              return const Center(child: CircularProgressIndicator());
                            }
                          },
                        ),
                      ),
                    )
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

//teachername,subject,section,userid,class
