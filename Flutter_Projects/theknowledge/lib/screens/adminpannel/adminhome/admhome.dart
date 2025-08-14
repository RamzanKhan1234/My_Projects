import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/screens/adminpannel/adminsubscr/adminaddsubjectscr.dart';
import 'package:theknowledge/screens/adminpannel/adminteacher/teacherdetails/adminaddteacherdet.dart';
import 'package:theknowledge/screens/adminpannel/adminteacher/teacherdetails/adminviewallteach.dart';
import 'package:theknowledge/screens/adminpannel/adminallusers/adminviewuserdet.dart';
import 'package:theknowledge/screens/adminpannel/adminhome/homefun.dart';
import 'package:theknowledge/screens/adminpannel/adminstd/adminaddstd.dart';
import 'package:theknowledge/screens/adminpannel/adminteacher/teacherdetails/adminviewteacherdet.dart';
import 'package:theknowledge/screens/adminpannel/adminteacher/teachersubject/adminviewteachlistasignsub.dart';
import 'package:theknowledge/utills/utills.dart';

class AdminHome extends StatelessWidget {
  const AdminHome({super.key});

  @override
  Widget build(BuildContext context) {
    final utils = Utils(context);
    return Scaffold(
      body: Container(
        height: utils.height(context, 1),
        width: utils.width(context, 1),
        color: const Color.fromARGB(255, 239, 221, 221),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                adminHome(
                  context: context,
                  firsttxt: "Student",
                  secondtxt: "Details",
                  imgpath: "assets/images/adminhome/adminhomei.png",
                ),
                SizedBox(
                  width: utils.width(context, 0.01),
                ),
                InkWell(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const AdminViewTeacherDet()));
                  },
                  child: adminHome(
                    context: context,
                    firsttxt: "Teacher",
                    secondtxt: "Details",
                    imgpath: "assets/images/adminhome/adminhomei.png",
                  ),
                ),
                SizedBox(
                  width: utils.width(context, 0.01),
                ),
                InkWell(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) =>
                                const AdminViewTeacherListAssigneSubject()));
                  },
                  child: BlocListener<AuthCubit, ApiState>(
                    listener: (context, state) {
                      // TODO: implement listener
                    },
                    child: adminHome(
                      context: context,
                      firsttxt: "Teachers",
                      secondtxt: "Subjects",
                      imgpath: "assets/images/adminhome/adminhomeii.png",
                    ),
                  ),
                ),
                SizedBox(
                  width: utils.width(context, 0.01),
                ),
                adminHome(
                  context: context,
                  firsttxt: "Students",
                  secondtxt: "Attendance",
                  imgpath: "assets/images/adminhome/adminhomeiii.png",
                ),
                SizedBox(
                  width: utils.width(context, 0.01),
                ),
                BlocListener<AuthCubit, ApiState>(
                  listener: (context, state) {
                    if (state.adminViewAllTeach != null &&
                        state.navigationFlags['teacher'] == true) {
                      context.read<AuthCubit>().clearNavigationFlag('teacher');
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AdminViewAllTeacher(),
                        ),
                        // hasnvaigateuser = false;
                        // hasnvaigateuser = false;
                        // context.read<AuthCubit>().emptyUserTeacherCibit();
                        // state.adminViewAllStd == null;
                      );
                    }
                  },
                  child: BlocBuilder<AuthCubit, ApiState>(
                    builder: (context, state) {
                      if (state.isLoadingAdminViewAllTeach) {
                        return adminHome(
                          context: context,
                          // firsttxt: "All",
                          // secondtxt: "Teacher",
                          imgpath: "assets/images/adminhome/adminhomeiv.png",
                          widget: const CircularProgressIndicator(),
                        );
                      }
                      // else if (state.adminViewAllTeach != null) {
                      //   WidgetsBinding.instance.addPostFrameCallback((_) {
                      //     Navigator.push(
                      //         context,
                      //         MaterialPageRoute(
                      //             builder: (_) => const AdminViewAllTeacher()));
                      //   });
                      // }
                      return InkWell(
                        onTap: () {
                          context
                              .read<AuthCubit>()
                              .adminViewAllTeachcubit('teacher');
                        },
                        child: adminHome(
                          context: context,
                          firsttxt: "All",
                          secondtxt: "Teacher",
                          imgpath: "assets/images/adminhome/adminhomeiv.png",
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            SizedBox(
              height: utils.height(context, 0.02),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const AdminAddSubjectScr()));
                  },
                  child: adminHome(
                    context: context,
                    firsttxt: "Add",
                    secondtxt: "Subjects",
                    imgpath: "assets/images/adminhome/adminhomev.png",
                  ),
                ),
                SizedBox(
                  width: utils.width(context, 0.01),
                ),
                adminHome(
                  context: context,
                  firsttxt: "Scrolling",
                  secondtxt: "Images",
                  imgpath: "assets/images/adminhome/adminhomevi.png",
                ),
                SizedBox(
                  width: utils.width(context, 0.01),
                ),
                adminHome(
                  context: context,
                  firsttxt: "Students",
                  secondtxt: "Task",
                  imgpath: "assets/images/adminhome/adminhomevii.png",
                ),
                SizedBox(
                  width: utils.width(context, 0.01),
                ),
                adminHome(
                  context: context,
                  firsttxt: "Students",
                  secondtxt: "Result",
                  imgpath: "assets/images/adminhome/adminhomeviii.png",
                ),
              ],
            ),
            SizedBox(
              height: utils.height(context, 0.02),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                adminHome(
                  context: context,
                  firsttxt: "Teachers",
                  secondtxt: "Attendance",
                  // imgheight: 100,
                  // imgwidth: 100,
                  imgpath: "assets/images/adminhome/adminhomeix.png",
                ),
                SizedBox(
                  width: utils.width(context, 0.01),
                ),
                adminHome(
                  context: context,
                  firsttxt: "All Users",
                  secondtxt: "View",
                  imgpath: "assets/images/adminhome/adminhomex.png",
                ),
                SizedBox(
                  width: utils.width(context, 0.01),
                ),
                BlocListener<AuthCubit, ApiState>(
                  listener: (context, state) {
                    if (state.adminViewAllStd != null &&
                        state.navigationFlags['student'] == true) {
                      context.read<AuthCubit>().clearNavigationFlag('student');
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AdminViewUserDet(),
                        ),
                      );
                      // then((_) {
                      //   hasnvaigateuser = false;
                      //   // hasnvaigateteach = false;
                      // });
                    }
                  },
                  child: BlocBuilder<AuthCubit, ApiState>(
                    builder: (context, state) {
                      if (state.isLoadingAdminViewAllStd) {
                        return adminHome(
                          context: context,
                          widget: const Center(
                            child: CircularProgressIndicator(),
                          ),
                          imgpath: "assets/images/adminhome/adminhomexi.png",
                        );
                      }
                      return InkWell(
                        onTap: () {
                          context
                              .read<AuthCubit>()
                              .adminViewAllUserscubit('student');
                        },
                        child: adminHome(
                          context: context,
                          firsttxt: "All",
                          secondtxt: "Students",
                          imgpath: "assets/images/adminhome/adminhomexi.png",
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(
                  width: utils.width(context, 0.01),
                ),
                InkWell(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => AdminAddTeacherDet()));
                  },
                  child: adminHome(
                    context: context,
                    firsttxt: "Add",
                    secondtxt: "Teachers",
                    imgpath: "assets/images/adminhome/adminhomexii.png",
                  ),
                ),
                SizedBox(
                  width: utils.width(context, 0.01),
                ),
                InkWell(
                  onTap: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (_) => AdminAddStd()));
                  },
                  child: adminHome(
                    context: context,
                    firsttxt: "Add",
                    secondtxt: "Students",
                    imgpath: "assets/images/adminhome/adminhomexi.png",
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
