import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/customwidget/adminbtn.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/screens/adminpannel/adminallusers/adminresetuserreg.dart';
import 'package:theknowledge/screens/adminpannel/adminstd/adminaddstddet.dart';

class AdminViewUserDet extends StatelessWidget {
  const AdminViewUserDet({super.key});

  @override
  Widget build(BuildContext context) {
    print('loaded state');
    var mWidth = MediaQuery.sizeOf(context).width * 1;
    var mHight = MediaQuery.sizeOf(context).height * 1;
    return Scaffold(
      appBar: AppBar(
        title: const Text('View All Users'),
        centerTitle: true,
        leading: IconButton(
            onPressed: () {
              // context.read<AuthCubit>().emptyUserCibit();
              Navigator.pop(context);
            },
            icon: const Icon(Icons.arrow_back)),
      ),
      body: Column(
        children: [
          Container(
            height: 50,
            width: double.infinity,
            color: Colors.blueGrey,
            child: Row(
              // mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  width: mWidth * 0.03,
                ),
                customText(
                  context: context,
                  text: 'Name',
                  textclr: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                SizedBox(
                  width: mWidth * 0.09,
                ),
                customText(
                  context: context,
                  text: 'email',
                  textclr: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                SizedBox(
                  width: mWidth * 0.09,
                ),
                customText(
                  context: context,
                  text: 'User Type',
                  textclr: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
                const Spacer(),
                adminbtn(
                  context: context,
                  text: 'Edit',
                  btnwidth: 0.07,
                  btnheight: 0.05,
                ),
                SizedBox(
                  width: mWidth * 0.03,
                ),
                adminbtn(
                  context: context,
                  text: 'Block',
                  btnwidth: 0.07,
                  btnheight: 0.05,
                ),
                SizedBox(
                  width: mWidth * 0.03,
                ),
              ],
            ),
          ),
          BlocBuilder<AuthCubit, ApiState>(
            builder: (context, state) {
              if (state.isLoadingAdminViewAllStd) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              } else if (state.adminViewAllStd != null) {
                return SizedBox(
                  height: mHight * 0.7,
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: List.generate(
                        state.adminViewAllStd!.userlist!.length,
                        (index) {
                          var name = state
                              .adminViewAllStd!.userlist![index].user!.name
                              .toString();
                          var email = state
                              .adminViewAllStd!.userlist![index].user!.email
                              .toString();
                          var usertype = state
                              .adminViewAllStd!.userlist![index].user!.usertype
                              .toString();
                          var stdDet = state
                              .adminViewAllStd!.userlist![index].details
                              .toString();
                          return Container(
                            child: Column(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                      border: Border.all(
                                          width: 1, color: Colors.black)),
                                  child: Row(
                                    children: [
                                      Column(
                                        children: [
                                          Row(
                                            children: [
                                              scrollabletext(context, 0.2, name,
                                                  Colors.black),
                                              scrollabletext(context, 0.3,
                                                  email, Colors.black),
                                              scrollabletext(context, 0.3,
                                                  usertype, Colors.black),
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
                                          BlocBuilder<AuthCubit, ApiState>(
                                            builder: (context, state) {
                                              if (state
                                                      .adminViewAllStd!
                                                      .userlist![index]
                                                      .details ==
                                                  'Student details assigned') {
                                                return Align(
                                                  alignment: Alignment.topLeft,
                                                  child: scrollabletext(
                                                      context,
                                                      0.8,
                                                      stdDet,
                                                      Colors.black),
                                                );
                                              }
                                              return scrollabletext(
                                                context,
                                                0.8,
                                                stdDet,
                                                Colors.black,
                                                0.2,
                                                InkWell(
                                                  onTap: () {
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder: (_) =>
                                                            AdminAddStudnetDet(
                                                          userid: state
                                                              .adminViewAllStd!
                                                              .userlist![index]
                                                              .user!
                                                              .id
                                                              .toString(),
                                                          userName: state
                                                              .adminViewAllStd!
                                                              .userlist![index]
                                                              .user!
                                                              .name
                                                              .toString(),
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                  child: adminbtn(
                                                    context: context,
                                                    text: 'edit',
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w500,
                                                    btnwidth: 0.06,
                                                    btnheight: 0.03,
                                                  ),
                                                ),
                                              );
                                            },
                                          ),
                                        ],
                                      ),
                                      const Spacer(),
                                      Row(
                                        children: [
                                          InkWell(
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (_) =>
                                                      AdminResetUserRegistration(
                                                    email: email,
                                                    name: name,
                                                    userid: state
                                                        .adminViewAllStd!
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
                                              text: 'Edit',
                                              btnwidth: 0.06,
                                            ),
                                          ),
                                          SizedBox(
                                            width: mWidth * 0.03,
                                          ),
                                          adminbtn(
                                            context: context,
                                            text: 'Active',
                                            btnwidth: 0.08,
                                          ),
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
                );
              }
              return InkWell(
                onTap: () {
                  context.read<AuthCubit>().adminViewAllUserscubit('student');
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

  scrollabletext(
    BuildContext context,
    double cWidth,
    String? text,
    Color? textclr, [
    double? sizeboxheight,
    Widget? widget,
    double? fontsize,
  ]) {
    var mWidth = MediaQuery.sizeOf(context).height * 1;
    return Container(
      width: mWidth * cWidth,
      decoration:
          BoxDecoration(border: Border.all(color: Colors.black, width: 1)),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(children: [
          customText(
            context: context,
            text: text,
            textclr: textclr,
            fontSize: fontsize ?? 20,
            fontWeight: FontWeight.bold,
          ),
          SizedBox(
            width: mWidth * (sizeboxheight ?? 0.000001),
          ),
          widget ?? Container()
        ]),
      ),
    );
  }
}
