import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/apirepositry.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/customwidget/adminbtn.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/screens/adminpannel/adminteacher/teachersubject/adminviewasingsubdet.dart';

class AdminViewTeacherListAssigneSubject extends StatelessWidget {
  const AdminViewTeacherListAssigneSubject({super.key});

  @override
  Widget build(BuildContext context) {
    var mHight = MediaQuery.sizeOf(context).height * 1;
    var mWidth = MediaQuery.sizeOf(context).width * 1;

    return BlocProvider(
      create: (context) {
        // Create the AuthCubit
        final authCubit = AuthCubit(ApiRepository());

        // Trigger the Cubit function when the BlocProvider is created
        WidgetsBinding.instance.addPostFrameCallback((_) {
          authCubit.adminViewAllTeachcubit('teacher');
        });

        return authCubit;
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Teacher List'),
        ),
        body: Column(
          children: [
            BlocBuilder<AuthCubit, ApiState>(
              builder: (context, state) {
                if (state.isLoadingAdminViewAllTeach) {
                  return const CircularProgressIndicator();
                } else if (state.adminViewAllTeach != null) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      height: mHight * 0.7,
                      width: double.infinity,
                      child: ListView.builder(
                        itemCount: state.adminViewAllTeach!.userlist!.length,
                        itemBuilder: (context, index) {
                          return Column(
                            children: [
                              SizedBox(
                                height: mHight * 0.02,
                              ),
                              Container(
                                height: mHight * 0.2,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Colors.blueAccent,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  children: [
                                    customText(
                                      context: context,
                                      text: state.adminViewAllTeach!
                                          .userlist![index].user!.name,
                                    ),
                                    SizedBox(width: mWidth * 0.02),
                                    customText(
                                      context: context,
                                      text: state.adminViewAllTeach!
                                          .userlist![index].user!.email,
                                    ),
                                    SizedBox(width: mWidth * 0.02),
                                    customText(
                                      context: context,
                                      text: state.adminViewAllTeach!
                                          .userlist![index].user!.usertype,
                                    ),
                                    SizedBox(width: mWidth * 0.02),
                                    const Spacer(),
                                    InkWell(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) =>
                                                AdminViewAssingeSubDet(
                                              name: state.adminViewAllTeach!
                                                  .userlist![index].user!.name
                                                  .toString(),
                                              teacherid: state
                                                  .adminViewAllTeach!
                                                  .userlist![index]
                                                  .user!
                                                  .id
                                                  .toString(),
                                            ),
                                          ),
                                        );
                                      },
                                      child: adminbtn(
                                        context: context,
                                        text: 'View',
                                        btnheight: 0.09,
                                        btnwidth: 0.1,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  );
                }
                return const Center(child: Text('No Data Available'));
              },
            ),
          ],
        ),
      ),
    );
  }
}
