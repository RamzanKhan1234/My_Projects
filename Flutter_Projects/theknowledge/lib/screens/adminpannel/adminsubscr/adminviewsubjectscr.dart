import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/customwidget/adminbtn.dart';
import 'package:theknowledge/customwidget/customtext.dart';

class AdminViewSubjectScreen extends StatelessWidget {
  const AdminViewSubjectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var mHight = MediaQuery.sizeOf(context).height * 1;
    var mWidth = MediaQuery.sizeOf(context).width * 1;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin View Subject'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SizedBox(
          height: mHight,
          width: mWidth,
          child: Column(
            children: [
              Container(
                height: mHight * 0.09,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.pink,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: SizedBox(
                  height: mHight * 0.07,
                  width: double.infinity,
                  child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 10,
                      itemBuilder: (context, index) {
                        return Row(
                          children: [
                            SizedBox(
                              width: mWidth * 0.02,
                            ),
                            InkWell(
                              onTap: () {
                                context
                                    .read<AuthCubit>()
                                    .adminViewSubjectCubit('${index + 1}');
                              },
                              child: adminbtn(
                                  context: context,
                                  text: "class: ${index + 1}",
                                  btnheight: 0.05,
                                  btnwidth: 0.2),
                            ),
                          ],
                        );
                      }),
                ),
              ),
              SizedBox(
                height: mHight * 0.02,
              ),
              // Container(
              //   height: mHight * 0.07,
              //   decoration: BoxDecoration(
              //     color: const Color.fromARGB(255, 161, 159, 153),
              //     borderRadius: BorderRadius.circular(10),
              //   ),
              //   child: Row(
              //     children: [
              //       SizedBox(
              //         width: mWidth * 0.05,
              //       ),
              //       Container(
              //         height: mHight * 0.05,
              //         width: mWidth * 0.1,
              //         decoration: BoxDecoration(
              //           color: const Color.fromARGB(255, 131, 84, 84),
              //           borderRadius: BorderRadius.circular(10),
              //         ),
              //         child: Center(
              //           child: customText(
              //               context: context,
              //               text: 'English',
              //               textclr: Colors.white),
              //         ),
              //       ),
              //     ],
              //   ),
              // ),
              BlocBuilder<AuthCubit, ApiState>(
                builder: (context, state) {
                  if (state.isLoadingAdminViewSubject) {
                    return Container(
                      height: mHight * 0.6,
                      width: double.infinity,
                      color: const Color.fromARGB(66, 222, 203, 203),
                      child: const Center(
                        child: CircularProgressIndicator(),
                      ),
                    );
                  } else if (state.adminViewSubjectM?.subjects != null) {
                    return Container(
                      height: mHight * 0.6,
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        color: Color.fromARGB(66, 222, 203, 203),
                      ),
                      child: ListView.builder(
                          itemCount: state.adminViewSubjectM?.subjects?.length,
                          itemBuilder: (context, index) {
                            // print(
                            //     'check this value ${state.adminViewSubjectM!.subjects![1].}');
                            // print(
                            //     'check this value ${state.adminViewSubjectM!.subjects!.map((e) => e.subjects)}');
                            return Column(
                              children: [
                                SizedBox(
                                  height: mHight * 0.01,
                                ),
                                Container(
                                  height: mHight * 0.07,
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(
                                        255, 161, 159, 153),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Row(
                                    children: [
                                      SizedBox(
                                        width: mWidth * 0.05,
                                      ),
                                      Container(
                                        height: mHight * 0.05,
                                        width: mWidth * 0.1,
                                        decoration: BoxDecoration(
                                          color: const Color.fromARGB(
                                              255, 131, 84, 84),
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        child: Center(
                                          child: customText(
                                              context: context,
                                              text: state.adminViewSubjectM!
                                                  .subjects![index].subjects
                                                  .toString(),
                                              textclr: Colors.white),
                                        ),
                                      ),
                                      SizedBox(
                                        width: mWidth * 0.7,
                                      ),
                                      const Icon(Icons.edit),
                                      SizedBox(
                                        width: mWidth * 0.06,
                                      ),
                                      const Icon(Icons.delete)
                                    ],
                                  ),
                                ),
                              ],
                            );
                          }),
                    );
                  } else if (state.adminViewSubjectM?.subjects != null) {
                    return Container(
                      height: mHight * 0.6,
                      width: double.infinity,
                      color: const Color.fromARGB(66, 222, 203, 203),
                      child: Center(
                        child: customText(
                          context: context,
                          text: 'No Subject found',
                        ),
                      ),
                    );
                  }
                  print(
                      'check state ${state.adminViewSubjectM?.message.toString()}');
                  return Container(
                      height: mHight * 0.6,
                      width: double.infinity,
                      color: const Color.fromARGB(66, 222, 203, 203),
                      child: Center(
                        child: customText(
                          context: context,
                          text: 'No Class Selected',
                        ),
                      ));
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
