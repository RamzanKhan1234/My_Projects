import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/customwidget/custombutton.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/customwidget/customtextformfeild.dart';
import 'package:theknowledge/screens/students/home/home.dart';
import 'package:theknowledge/screens/teachers/teacherhome/teacherhome.dart';
import 'package:theknowledge/utills/utills.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final TextEditingController? namec = TextEditingController();
  final TextEditingController? emailc = TextEditingController();
  final TextEditingController? usertypec = TextEditingController();
  final TextEditingController? passwordc = TextEditingController();
  final TextEditingController? retypepasswordc = TextEditingController();
  Future<void> singup(BuildContext context) async {
    final authcubit = context.read<AuthCubit>();
    authcubit.signupUser(
      namec!.text,
      emailc!.text,
      usertypec!.text,
      passwordc!.text,
      retypepasswordc!.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final utils = Utils(context);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: utils.height(context, 0.5),
                width: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage("assets/images/signup/signup.png"),
                    fit: BoxFit.fill,
                  ),
                ),
              ),
              customText(
                context: context,
                text: "SingUp",
                fontSize: 25,
                fontWeight: FontWeight.w600,
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10, right: 10),
                child: Column(
                  children: [
                    SizedBox(
                      height: utils.height(context, 0.01),
                    ),
                    customTextFormFeild(
                        context: context, labletext: "name", controller: namec),
                    SizedBox(
                      height: utils.height(context, 0.01),
                    ),
                    customTextFormFeild(
                      context: context,
                      labletext: "Email...",
                      controller: emailc,
                    ),
                    SizedBox(
                      height: utils.height(context, 0.01),
                    ),
                    customTextFormFeild(
                        context: context,
                        labletext: "usertype",
                        controller: usertypec),
                    SizedBox(
                      height: utils.height(context, 0.01),
                    ),
                    customTextFormFeild(
                        context: context,
                        labletext: "Password",
                        controller: passwordc),
                    SizedBox(
                      height: utils.height(context, 0.05),
                    ),
                    customTextFormFeild(
                        context: context,
                        labletext: "Retype_Password",
                        controller: retypepasswordc),
                    SizedBox(
                      height: utils.height(context, 0.05),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        BlocBuilder<AuthCubit, ApiState>(
                          builder: (context, state) {
                            if (state.isLoadingSignup) {
                              return const CircularProgressIndicator();
                            } else if (state.errorSignup != null) {
                              print(state.errorSignup);
                              return Text("Error state :${state.errorSignup}");
                            } else if (state.signupData != null) {
                              if (state.signupData!.user!.usertype != null) {
                                final states = state.signupData!.user!.usertype;
                                WidgetsBinding.instance
                                    .addPostFrameCallback((_) {
                                  if (states == "student") {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => const HomeScreen(),
                                      ),
                                    );
                                  } else {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => const TeacherHome(),
                                      ),
                                    );
                                  }
                                });
                              }
                              return const Text("SingUp Successfully");
                            } else {
                              return Column(
                                children: [
                                  ElevatedButton(
                                    onPressed: () {
                                      // context.read<AuthCubit>().signupUser();
                                    },
                                    child: const Text('Signup'),
                                  ),
                                ],
                              );
                            }
                            // return Container(
                            //   child: Text("hello how are you"),
                            // );
                          },
                        ),
                      ],
                    ),
                    InkWell(
                      child: custombutton(context, "SignUp"),
                      onTap: () {
                        singup(context);
                        // Navigator.push(
                        //     context,
                        //     MaterialPageRoute(
                        //         builder: (_) => const LoginScreen()));
                        // context.read<AuthCubit>().signupUser();
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
