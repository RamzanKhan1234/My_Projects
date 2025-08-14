import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/apirepositry.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/customwidget/adminbtn.dart';
import 'package:theknowledge/customwidget/customtextformfeild.dart';
import 'package:theknowledge/utills/utills.dart';

class AdminResetUserRegistration extends StatelessWidget {
  final String? name;
  final String? email;
  final String? userid;
  AdminResetUserRegistration({super.key, this.name, this.email, this.userid});

  final TextEditingController? nameC = TextEditingController();

  final TextEditingController? emailC = TextEditingController();

  final TextEditingController passwordC = TextEditingController();

  final TextEditingController retypePasswordC = TextEditingController();

  @override
  Widget build(BuildContext context) {
    nameC!.text = name!;
    emailC!.text = email!;
    var mheight = MediaQuery.sizeOf(context).height * 1;
    var mwidth = MediaQuery.sizeOf(context).width * 1;
    return BlocProvider(
      create: (context) => AuthCubit(ApiRepository()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Admin Edit User Registration'),
          centerTitle: true,
        ),
        body: SizedBox(
          height: mheight,
          width: mwidth,
          child: Padding(
            padding: const EdgeInsets.only(left: 10, right: 10),
            child: Column(
              children: [
                const SizedBox(
                  height: 15,
                ),
                customTextFormFeild(
                  context: context,
                  labletext: 'enter name',
                  controller: nameC,
                ),
                const SizedBox(
                  height: 15,
                ),
                customTextFormFeild(
                  context: context,
                  labletext: 'enter email',
                  controller: emailC,
                ),
                const SizedBox(
                  height: 15,
                ),
                customTextFormFeild(
                  context: context,
                  labletext: 'enter password',
                  controller: passwordC,
                ),
                const SizedBox(
                  height: 15,
                ),
                customTextFormFeild(
                  context: context,
                  labletext: 'enter retypepassword',
                  controller: retypePasswordC,
                ),
                SizedBox(
                  height: mheight * 0.2,
                ),
                BlocListener<AuthCubit, ApiState>(
                  listener: (context, state) {
                    // Handle navigation or any side effects
                    if (state.adminResetUserRegistration != null) {
                      // Navigator.push(
                      //   context,
                      //   MaterialPageRoute(
                      //     builder: (_) => AdminViewUserDet(),
                      //   ),
                      // ).then((_) {
                      //   print('object');
                      //   // Use the existing context from the closure
                      //   return context
                      //       .read<AuthCubit>()
                      //       .adminViewAllUserscubit('student');
                      // });
                    }
                  },
                  child: BlocBuilder<AuthCubit, ApiState>(
                    builder: (context, state) {
                      if (state.isLoadingAdminResetUserReg) {
                        return adminbtn(
                          context: context,
                          widget: const Center(
                            child: CircularProgressIndicator(),
                          ),
                          btnwidth: 1,
                        );
                      }

                      // If not loading, display the form button
                      return InkWell(
                        onTap: () {
                          if (!emailC!.text.contains('@gmail.com')) {
                            Utils(context).showMessage(context,
                                'Please enter a valid @gmail.com email');
                          } else if (passwordC.text.length < 9 &&
                              passwordC.text.isNotEmpty) {
                            Utils(context).showMessage(context,
                                'Password must contain more than 9 characters');
                          } else if (passwordC.text != retypePasswordC.text) {
                            Utils(context)
                                .showMessage(context, 'Passwords do not match');
                          } else {
                            context
                                .read<AuthCubit>()
                                .adminResetUserRegistrationCubit(
                                  nameC!.text,
                                  emailC!.text,
                                  passwordC.text,
                                  retypePasswordC.text,
                                  userid.toString(),
                                );
                          }
                        },
                        child: adminbtn(
                          context: context,
                          text: 'Submit',
                          btnwidth: 1,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
