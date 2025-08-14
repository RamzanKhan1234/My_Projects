import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/customwidget/adminbtn.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/screens/adminpannel/adminteacher/teacherdetails/adminviewcnic.dart';
import 'package:theknowledge/utills/utills.dart';

class AdminViewTeacherDet extends StatelessWidget {
  const AdminViewTeacherDet({super.key});

  @override
  Widget build(BuildContext context) {
    var mHight = MediaQuery.sizeOf(context).height * 1;
    var mWidth = MediaQuery.sizeOf(context).width * 1;

    return Scaffold(
      appBar: AppBar(
        title: const Text('View All Users'),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      body: Column(
        children: [
          Container(
            height: 50,
            width: double.infinity,
            color: Colors.blueGrey,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  width: mWidth * 0.02,
                ),
                customText(
                  context: context,
                  text: 'Cnic',
                  textclr: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                SizedBox(
                  width: mWidth * 0.135,
                ),
                customText(
                  context: context,
                  text: 'age',
                  textclr: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                SizedBox(
                  width: mWidth * 0.02,
                ),
                customText(
                  context: context,
                  text: 'Address',
                  textclr: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                SizedBox(
                  width: mWidth * 0.12,
                ),
                customText(
                  context: context,
                  text: 'Salary',
                  textclr: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                const Spacer(),
                adminbtn(
                  context: context,
                  text: 'Edit',
                  fontSize: 16,
                  btnwidth: 0.05,
                  btnheight: 0.04,
                ),
                SizedBox(
                  width: mWidth * 0.01,
                ),
                adminbtn(
                  context: context,
                  text: 'Delete',
                  fontSize: 16,
                  btnwidth: 0.06,
                  btnheight: 0.04,
                ),
                SizedBox(
                  width: mWidth * 0.01,
                ),
                adminbtn(
                  context: context,
                  text: 'Document',
                  fontSize: 16,
                  btnwidth: 0.09,
                  btnheight: 0.04,
                ),
                SizedBox(
                  width: mWidth * 0.01,
                ),
                adminbtn(
                  context: context,
                  text: 'Cnic',
                  fontSize: 16,
                  btnwidth: 0.07,
                  btnheight: 0.04,
                ),
                SizedBox(
                  width: mWidth * 0.01,
                ),
              ],
            ),
          ),
          BlocBuilder<AuthCubit, ApiState>(
            builder: (context, state) {
              if (state.isLoadingAdminViewTeacherDet) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              } else if (state.adminViewTeacherDetM != null) {
                return SizedBox(
                  height: mHight * 0.7,
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: List.generate(
                          state.adminViewTeacherDetM!.map((id) => id.id).length,
                          (index) {
                            return Container(
                              child: Column(
                                children: [
                                  Container(
                                    height: mHight * 0.1,
                                    decoration: BoxDecoration(
                                        border: Border.all(
                                            width: 1, color: Colors.black)),
                                    child: Row(
                                      children: [
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Utils(context).scrollabletext(
                                                    context,
                                                    0.3,
                                                    state
                                                        .adminViewTeacherDetM![
                                                            index]
                                                        .cnicNo,
                                                    Colors.black),
                                                Utils(context).scrollabletext(
                                                    context,
                                                    0.06,
                                                    state
                                                        .adminViewTeacherDetM![
                                                            index]
                                                        .age,
                                                    Colors.black),
                                                Utils(context).scrollabletext(
                                                  context,
                                                  0.4,
                                                  state
                                                      .adminViewTeacherDetM![
                                                          index]
                                                      .address,
                                                  Colors.black,
                                                ),
                                                Utils(context).scrollabletext(
                                                  context,
                                                  0.1,
                                                  state
                                                      .adminViewTeacherDetM![
                                                          index]
                                                      .salary,
                                                  Colors.black,
                                                ),
                                                // scrollabletext(context, 0.1,name),
                                                // Container(
                                                //   child: Text(
                                                //     state.adminViewAllStd!.userlist![index]
                                                //         .user!.name
                                                //         .toString(),
                                                //   ),
                                                // ),
                                              ],
                                            ),
                                            // BlocBuilder<AuthCubit, ApiState>(
                                            //   builder: (context, state) {
                                            //     if (state
                                            //             .adminViewAllStd!
                                            //             .userlist![index]
                                            //             .details ==
                                            //         'Student details assigned') {
                                            //       return Align(
                                            //         alignment: Alignment.topLeft,
                                            //         child: Utils(context)
                                            //             .scrollabletext(
                                            //                 context,
                                            //                 0.8,
                                            //                 stdDet,
                                            //                 Colors.black),
                                            //       );
                                            //     }
                                            //     return Utils(context)
                                            //         .scrollabletext(
                                            //       context,
                                            //       0.8,
                                            //       stdDet,
                                            //       Colors.black,
                                            //       0.2,
                                            //       // InkWell(
                                            //       //   onTap: () {
                                            //       //     Navigator.push(
                                            //       //       context,
                                            //       //       MaterialPageRoute(
                                            //       //         builder: (_) =>
                                            //       //             AdminAddStudnetDet(
                                            //       //           userid: state
                                            //       //               .adminViewAllStd!
                                            //       //               .userlist![index]
                                            //       //               .user!
                                            //       //               .id
                                            //       //               .toString(),
                                            //       //           userName: state
                                            //       //               .adminViewAllStd!
                                            //       //               .userlist![index]
                                            //       //               .user!
                                            //       //               .name
                                            //       //               .toString(),
                                            //       //         ),
                                            //       //       ),
                                            //       //     );
                                            //       //   },
                                            //       //   child: adminbtn(
                                            //       //     context: context,
                                            //       //     text: 'edit',
                                            //       //     fontSize: 14,
                                            //       //     fontWeight: FontWeight.w500,
                                            //       //     btnwidth: 0.06,
                                            //       //     btnheight: 0.03,
                                            //       //   ),
                                            //       // ),
                                            //     );
                                            //   },
                                            // ),
                                          ],
                                        ),
                                        const Spacer(),
                                        Row(
                                          children: [
                                            // InkWell(
                                            //   onTap: () {
                                            //     Navigator.push(
                                            //       context,
                                            //       MaterialPageRoute(
                                            //         builder: (_) =>
                                            //             AdminResetUserRegistration(
                                            //           email: email,
                                            //           name: name,
                                            //           userid: state
                                            //               .adminViewAllStd!
                                            //               .userlist![index]
                                            //               .user!
                                            //               .id
                                            //               .toString(),
                                            //         ),
                                            //       ),
                                            //     );
                                            //   },
                                            //   child: adminbtn(
                                            //     context: context,
                                            //     text: 'Edit',
                                            //     btnwidth: 0.06,
                                            //   ),
                                            // ),

                                            Icon(Icons.edit),
                                            SizedBox(
                                              width: mWidth * 0.04,
                                            ),
                                            BlocBuilder<AuthCubit, ApiState>(
                                              builder: (context, state) {
                                                if (state
                                                        .adminDeleteTeacherDetM !=
                                                    null) {
                                                  return Text('data');
                                                  // WidgetsBinding.instance.addPostFrameCallback((_){

                                                  // });
                                                }
                                                return InkWell(
                                                    onTap: () {
                                                      context
                                                          .read<AuthCubit>()
                                                          .adminDeleteTeacherDetM(
                                                              state
                                                                  .adminViewTeacherDetM![
                                                                      index]
                                                                  .id
                                                                  .toString());
                                                    },
                                                    child: Icon(Icons.delete));
                                              },
                                            ),
                                            SizedBox(
                                              width: mWidth * 0.04,
                                            ),
                                            Container(
                                              height: mHight * 0.08,
                                              width: mWidth * 0.07,
                                              decoration: BoxDecoration(
                                                color: Colors.lightBlue,
                                                borderRadius:
                                                    BorderRadiusDirectional
                                                        .circular(10),
                                              ),
                                              child: const Icon(
                                                Icons.picture_as_pdf,
                                                size: 35,
                                              ),
                                            ),
                                            SizedBox(
                                              width: mWidth * 0.03,
                                            ),
                                            InkWell(
                                                onTap: () {
                                                  Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                          builder: (_) =>
                                                              CheckImage(
                                                                imageone: state
                                                                    .adminViewTeacherDetM![
                                                                        index]
                                                                    .imageOne,
                                                                imagetow: state
                                                                    .adminViewTeacherDetM![
                                                                        index]
                                                                    .imageTwo,
                                                              )));
                                                  // Navigator.push(
                                                  //   context,
                                                  //   MaterialPageRoute(
                                                  //     builder: (_) =>
                                                  //         AdminViewCnicPic(
                                                  //       frontimg: state
                                                  //           .adminViewTeacherDetM![
                                                  //               index]
                                                  //           .imageOne,
                                                  //       backimg: state
                                                  //           .adminViewTeacherDetM![
                                                  //               index]
                                                  //           .imageTwo,
                                                  //     ),
                                                  //   ),
                                                  // );
                                                },
                                                child: Icon(Icons.image)
                                                // Container(
                                                //   height: mHight * 0.08,
                                                //   width: mWidth * 0.07,
                                                //   decoration: BoxDecoration(
                                                //     color: Colors.lightBlue,
                                                //     borderRadius:
                                                //         BorderRadiusDirectional
                                                //             .circular(10),
                                                //   ),
                                                //   child: Image.network(
                                                //     state
                                                //         .adminViewTeacherDetM![
                                                //             index]
                                                //         .imageOne
                                                //         .toString(),
                                                //   ),
                                                // ),

                                                ),
                                            // adminbtn(
                                            //     context: context,

                                            //     btnwidth: 0.08,
                                            //     btnheight: 0.04,
                                            //     w),
                                            SizedBox(
                                              width: mWidth * 0.03,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 10,
                                  )
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                );
              }
              return InkWell(
                onTap: () {
                  context.read<AuthCubit>().adminViewTeacherDetCubit();
                  // ApiRepository().adminViewAllUsersfn();
                },
                child: Container(
                  child: const Text(
                    'check this function',
                  ),
                ),
              );
            },
          )
        ],
      ),
    );
  }
}
