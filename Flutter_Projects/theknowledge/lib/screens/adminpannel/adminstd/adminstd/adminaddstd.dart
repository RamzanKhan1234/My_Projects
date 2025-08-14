import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/customwidget/adminbtn.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/customwidget/customtextformfeild.dart';
import 'package:theknowledge/screens/adminpannel/adminstd/adminstddet/adminaddstdsf.dart';

class AdminAddStd extends StatelessWidget {
  AdminAddStd({super.key});

  final TextEditingController nameC = TextEditingController();
  final TextEditingController emailC = TextEditingController();
  final TextEditingController userTypeC = TextEditingController();
  final TextEditingController passwordC = TextEditingController();
  final TextEditingController retypepasswordC = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Create New Student'),
        centerTitle: true,
      ),
      body: SizedBox(
        height: MediaQuery.sizeOf(context).height * 1,
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.only(left: 10, right: 10),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 20,
                ),
                BlocBuilder<AuthCubit, ApiState>(
                  builder: (context, state) {
                    if (state.adminRegisterStd?.message != null) {
                      return Center(
                        child: customText(
                            context: context,
                            text: state.adminRegisterStd?.message.toString(),
                            fontSize: 18),
                      );
                    }
                    return Container();
                  },
                ),
                const SizedBox(
                  height: 20,
                ),
                customText(
                  context: context,
                  text: 'Enter Name',
                  fontSize: 20,
                ),
                customTextFormFeild(
                  context: context,
                  labletext: 'name',
                  controller: nameC,
                ),
                const SizedBox(
                  height: 10,
                ),
                customText(
                  context: context,
                  text: 'Enter Email',
                  fontSize: 20,
                ),
                customTextFormFeild(
                    context: context, labletext: 'Email', controller: emailC),
                const SizedBox(
                  height: 10,
                ),
                customText(
                  context: context,
                  text: 'Enter Password',
                  fontSize: 20,
                ),
                customTextFormFeild(
                  context: context,
                  labletext: 'Password',
                  controller: passwordC,
                ),
                const SizedBox(
                  height: 10,
                ),
                customText(
                  context: context,
                  text: 'Enter Retype Password',
                  fontSize: 20,
                ),
                customTextFormFeild(
                    context: context,
                    labletext: 'Retype Password',
                    controller: retypepasswordC),
                // Spacer(),
                const SizedBox(
                  height: 40,
                ),
                BlocListener<AuthCubit, ApiState>(
                  listener: (context, state) {
                    if (state.adminRegisterStd?.message != null) {
                      const ScaffoldMessenger(
                        child: SnackBar(
                          content: Text('email already exists'),
                          duration: Duration(seconds: 6),
                        ),
                      );
                    } else if (state.adminRegisterStd?.user != null &&
                        state.navigationFlags['adminregisteruser'] == true) {
                      String? username =
                          state.adminRegisterStd!.user!.name.toString();
                      String? userid =
                          state.adminRegisterStd!.user!.id.toString();
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => SuccessfullyAddStudent(
                            userid: userid,
                            name: username,
                          ),
                        ),
                      );
                      context
                          .read<AuthCubit>()
                          .clearNavigationFlag('adminregisterstuent');
                    }
                  },
                  child: BlocBuilder<AuthCubit, ApiState>(
                    builder: (context, state) {
                      if (state.isLoadingAdminResgisterStd) {
                        return const Center(
                          child: CircularProgressIndicator(),
                        );
                      }
                      // else if (state.signupData != null) {
                      //   WidgetsBinding.instance.addPostFrameCallback((_) {
                      //     Navigator.pushReplacement(
                      //       context,
                      //       MaterialPageRoute(
                      //         builder: (_) =>
                      //             const AddStudentDetailSuccessfly(),
                      //       ),
                      //     );

                      //     // ScaffoldMessenger(
                      //     //   child: SnackBar(
                      //     //     duration: Duration(seconds: 6),
                      //     //     content: Text(
                      //     //       'Enter Data Successfully',
                      //     //     ),
                      //     //   ),
                      //     // );
                      //   });
                      // }
                      return InkWell(
                        onTap: () {
                          // ignore: avoid_print
                          print(1);
                          context.read<AuthCubit>().adminRegisterStudent(
                                nameC.text,
                                emailC.text,
                                'student',
                                passwordC.text,
                                retypepasswordC.text,
                              );
                        },
                        child: adminbtn(
                          context: context,
                          text: 'Submint',
                          btnwidth: 1,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
