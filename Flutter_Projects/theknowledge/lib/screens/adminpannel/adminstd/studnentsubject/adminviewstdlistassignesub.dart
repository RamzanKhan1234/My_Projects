import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/apirepositry.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/customwidget/adminbtn.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/screens/adminpannel/adminstd/studnentsubject/adminviewassignestdsub.dart';

class AdminViewStudentListAssigneSubjectS extends StatelessWidget {
  const AdminViewStudentListAssigneSubjectS({
    super.key,
  });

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
          authCubit.adminViewStdDetCubit();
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
                if (state.isLoadingAdminViewStdDet) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state.adminViewStdDetM != null) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SizedBox(
                      height: mHight * 0.7,
                      width: double.infinity,
                      child: ListView.builder(
                        itemCount: state.adminViewStdDetM!.length,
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
                                      text: state.adminViewStdDetM![index].name,
                                    ),
                                    SizedBox(width: mWidth * 0.02),
                                    customText(
                                      context: context,
                                      text:
                                          state.adminViewStdDetM![index].rollNo,
                                    ),
                                    SizedBox(width: mWidth * 0.02),
                                    customText(
                                      context: context,
                                      text: state.adminViewStdDetM![index].clas,
                                    ),
                                    SizedBox(width: mWidth * 0.02),
                                    // customText(
                                    //   context: context,
                                    //   text:
                                    //       state.adminViewStdDetM![index].userId,
                                    // ),
                                    SizedBox(width: mWidth * 0.02),
                                    const Spacer(),
                                    InkWell(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) =>
                                                AdminViewAssingeStudentSubject(
                                              stdname: state
                                                  .adminViewStdDetM![index]
                                                  .name,
                                              stdrollno: state
                                                  .adminViewStdDetM![index]
                                                  .rollNo,
                                              stdurserid: state
                                                  .adminViewStdDetM![index]
                                                  .userId,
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
