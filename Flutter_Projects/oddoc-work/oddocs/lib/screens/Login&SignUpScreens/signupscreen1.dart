// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:oddoc/cubit/auth/authcubit_cubit.dart';
import 'package:oddoc/custom_widgets/arrowbtn.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';
import 'package:oddoc/custom_widgets/oddoctextformfeild.dart';

class SignUpScreen1 extends StatefulWidget {
  const SignUpScreen1({super.key});

  @override
  State<SignUpScreen1> createState() => _SignUpScreen1State();
}

class _SignUpScreen1State extends State<SignUpScreen1> {
  TextEditingController emailc = TextEditingController();
  // TextEditingController usernamec = TextEditingController();
  // TextEditingController passwordc = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height,
          width: MediaQuery.sizeOf(context).width,
          child: SingleChildScrollView(
            child: Column(
              children: [
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      CircileBtn(
                        onpress: () {
                          Navigator.pop(context);
                        },
                      ),
                      const OdDocText(
                        text: "Sign up to OdDoc",
                        fontfamily: "Poppins",
                        fontsize: 26,
                        fontweight: FontWeight.w500,
                        clrtxt: Color(0xff333333),
                      ),
                      SizedBox(
                        height: MediaQuery.sizeOf(context).height * 0.02,
                      ),
                      const OdDocText(
                        textAlign: TextAlign.center,
                        text: "please enter you email",
                        fontfamily: "",
                        fontsize: 14,
                        fontweight: FontWeight.w400,
                        clrtxt: Color(0xff000000),
                      ),
                      // BlocBuilder<AuthcubitCubit, AuthcubitState>(
                      //   builder: (context, state) {
                      //     if (state is SingupLoading) {
                      //       String message = state.emails.isEmpty
                      //           ? " please enter you email"
                      //           : "Verify your email to proceed";
                      //       return OdDocText(
                      //         textAlign: TextAlign.center,
                      //         text: "$message",
                      //         fontfamily: "",
                      //         fontsize: 14,
                      //         fontweight: FontWeight.w400,
                      //         clrtxt: Color(0xff000000),
                      //       );
                      //     } else {
                      //       return OdDocText(
                      //         textAlign: TextAlign.center,
                      //         text: "please enter you email",
                      //         fontfamily: "",
                      //         fontsize: 14,
                      //         fontweight: FontWeight.w400,
                      //         clrtxt: Color(0xff000000),
                      //       );
                      //     }
                      //   },
                      // ),
                      SizedBox(
                        height: MediaQuery.sizeOf(context).height * 0.02,
                      ),
                      const Align(
                        alignment: Alignment.bottomLeft,
                        child: Padding(
                          padding: EdgeInsets.only(left: 19),
                          child: OdDocText(
                            text: "Email",
                            clrtxt: Color(0xff333333),
                            fontfamily: 'Poppins',
                            fontsize: 15,
                            fontweight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                          left: 13,
                          right: 13,
                          top: 8,
                          bottom: 8,
                        ),
                        child: Container(
                          color: const Color(0xffEBF7FF),
                          child: OdDocTextFormFeild(
                            // onchange: (value) {
                            //   context.read<AuthcubitCubit>().changeEmail(value);
                            // },
                            controller: emailc,
                            text: "Enter your email address",
                          ),
                        ),
                      ),
                      // Padding(
                      //   padding: const EdgeInsets.only(
                      //     left: 13,
                      //     right: 13,
                      //     top: 8,
                      //     bottom: 8,
                      //   ),
                      //   child: Container(
                      //     color: const Color(0xffEBF7FF),
                      //     child: OdDocTextFormFeild(
                      //       // onchange: (value) {
                      //       //   context.read<AuthcubitCubit>().changeEmail(value);
                      //       // },
                      //       controller: passwordc,
                      //       text: "Enter your password",
                      //     ),
                      //   ),
                      // ),
                      // Padding(
                      //   padding: const EdgeInsets.only(
                      //     left: 13,
                      //     right: 13,
                      //     top: 8,
                      //     bottom: 8,
                      //   ),
                      //   child: Container(
                      //     color: const Color(0xffEBF7FF),
                      //     child: OdDocTextFormFeild(
                      //       // onchange: (value) {
                      //       //   context.read<AuthcubitCubit>().changeEmail(value);
                      //       // },
                      //       controller: usernamec,
                      //       text: "Enter your username",
                      //     ),
                      //   ),
                      // ),
                      SizedBox(
                        height: MediaQuery.sizeOf(context).height * 0.02,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 10, right: 10),
                        child: Card(
                          elevation: 5,
                          child: BlocBuilder<AuthcubitCubit, AuthcubitState>(
                            builder: (context, state) {
                              if (state is EmailLoading) {
                                return const CircularProgressIndicator();
                              } else if (state is EmailLoaded) {
                                return InkWell(
                                  onTap: () {
                                    context
                                        .read<AuthcubitCubit>()
                                        .userEmailCheck(emailc.text, context);
                                  },
                                  child: Container(
                                    height: MediaQuery.sizeOf(context).height *
                                        0.051,
                                    width: double.infinity,
                                    color: const Color(0xff24B0FF),
                                    // ignore: prefer_const_constructors
                                    child: Center(
                                      child: const OdDocText(
                                        text: "Continue",
                                        clrtxt: Color(0xffFFFFFF),
                                        fontsize: 15,
                                        fontweight: FontWeight.w500,
                                        fontfamily: "Poppins",
                                      ),
                                    ),
                                  ),
                                );
                              } else if (state is EmailError) {
                                return const Text("technical error");
                              }
                              return InkWell(
                                onTap: () {
                                  context
                                      .read<AuthcubitCubit>()
                                      .userEmailCheck(emailc.text, context);
                                  // context.read<AuthcubitCubit>().U
                                  // context
                                  //     .read<AuthcubitCubit>()
                                  //     .userSignupfirst(emailc.text, context);
                                  // context
                                  //     .read<AuthcubitCubit>()
                                  //     .emailpasswrodcheck();
                                  // BlocBuilder<AuthcubitCubit, AuthcubitState>(
                                  //   builder: (context, state) {
                                  //     if (state is SingupLoading) {
                                  //       return CircularProgressIndicator();
                                  //     } else if (state is SignupLoadedState) {
                                  //       return Text("go to next screen");
                                  //     } else if (state is SignuperrorState) {
                                  //       return Text("Face an Error");
                                  //     } else {
                                  //       return Container(
                                  //         height: MediaQuery.sizeOf(context)
                                  //                 .height *
                                  //             0.051,
                                  //         width: double.infinity,
                                  //         color: const Color(0xff24B0FF),
                                  //         // ignore: prefer_const_constructors
                                  //         child: Center(
                                  //           child: const OdDocText(
                                  //             text: "Continue",
                                  //             clrtxt: Color(0xffFFFFFF),
                                  //             fontsize: 15,
                                  //             fontweight: FontWeight.w500,
                                  //             fontfamily: "Poppins",
                                  //           ),
                                  //         ),
                                  //       );
                                  //     }
                                  //   },
                                  // );
                                  //complete here
                                  // Navigator.push(
                                  //   context,
                                  //   MaterialPageRoute(
                                  //     builder: (_) =>
                                  //         const SignupScreen1point2(),
                                  //   ),
                                  // );
                                },
                                child: Container(
                                  height:
                                      MediaQuery.sizeOf(context).height * 0.051,
                                  width: double.infinity,
                                  color: const Color(0xff24B0FF),
                                  // ignore: prefer_const_constructors
                                  child: Center(
                                    child: const OdDocText(
                                      text: "Continue",
                                      clrtxt: Color(0xffFFFFFF),
                                      fontsize: 15,
                                      fontweight: FontWeight.w500,
                                      fontfamily: "Poppins",
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                      SizedBox(
                        height: MediaQuery.sizeOf(context).height * 0.03,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            color: const Color(0xff666666),
                            height: 1,
                            width: MediaQuery.sizeOf(context).width * 0.36,
                          ),
                          const SizedBox(
                            width: 15,
                          ),
                          const OdDocText(
                            fontsize: 18,
                            fontfamily: "Poppins",
                            fontweight: FontWeight.w400,
                            text: "or",
                            clrtxt: Colors.black,
                          ),
                          const SizedBox(
                            width: 15,
                          ),
                          Container(
                            height: 1,
                            width: MediaQuery.sizeOf(context).width * 0.36,
                            color: const Color(0xff666666),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: MediaQuery.sizeOf(context).height * 0.03,
                      ),
                      // Padding(
                      //   padding: const EdgeInsets.only(left: 10, right: 10),
                      //   child: Container(
                      //     height: MediaQuery.sizeOf(context).height * 0.051,
                      //     width: double.infinity,
                      //     decoration: BoxDecoration(
                      //       color: Colors.white,
                      //       border: Border.all(
                      //         color: Colors.black,
                      //         width: 1,
                      //       ),
                      //     ),
                      //     child: Center(
                      //       child: Row(
                      //         mainAxisAlignment: MainAxisAlignment.center,
                      //         children: [
                      //           Image.asset(
                      //             "Assets/images/google.png",
                      //             height: 30,
                      //             width: 30,
                      //           ),
                      //           SizedBox(
                      //             width:
                      //                 MediaQuery.sizeOf(context).width * 0.02,
                      //           ),
                      //           const OdDocText(
                      //             text: "Continue with Google",
                      //             clrtxt: Color(0xff333333),
                      //             fontsize: 15,
                      //             fontweight: FontWeight.w500,
                      //             fontfamily: "Poppins",
                      //           ),
                      //         ],
                      //       ),
                      //     ),
                      //   ),
                      // ),
                      // SizedBox(
                      //   height: MediaQuery.sizeOf(context).height * 0.012,
                      // ),
                      // Padding(
                      //   padding: const EdgeInsets.only(left: 10, right: 10),
                      //   child: Container(
                      //     height: MediaQuery.sizeOf(context).height * 0.051,
                      //     width: double.infinity,
                      //     color: const Color(0xff1877F2),
                      //     child: Row(
                      //       mainAxisAlignment: MainAxisAlignment.center,
                      //       children: [
                      //         Image.asset(
                      //           "Assets/images/facebook_logo.png",
                      //           height: 30,
                      //           width: 30,
                      //         ),
                      //         SizedBox(
                      //           width: MediaQuery.sizeOf(context).width * 0.02,
                      //         ),
                      //         const Center(
                      //           child: OdDocText(
                      //             text: "Continue with Facebook",
                      //             clrtxt: Color(0xffFFFFFF),
                      //             fontsize: 15,
                      //             fontweight: FontWeight.w500,
                      //             fontfamily: "Poppins",
                      //           ),
                      //         ),
                      //       ],
                      //     ),
                      //   ),
                      // ),
                      // SizedBox(
                      //   height: MediaQuery.sizeOf(context).height * 0.012,
                      // ),
                      // Padding(
                      //   padding: const EdgeInsets.only(left: 10, right: 10),
                      //   child: Container(
                      //     height: MediaQuery.sizeOf(context).height * 0.051,
                      //     width: double.infinity,
                      //     decoration: BoxDecoration(
                      //       color: Colors.white,
                      //       border: Border.all(
                      //         color: Colors.black,
                      //         width: 1,
                      //       ),
                      //     ),
                      //     child: Row(
                      //       mainAxisAlignment: MainAxisAlignment.center,
                      //       children: [
                      //         Image.asset(
                      //           "Assets/images/xlogo.png",
                      //           height: 30,
                      //           width: 30,
                      //         ),
                      //         SizedBox(
                      //           width: MediaQuery.sizeOf(context).width * 0.02,
                      //         ),
                      //         const Center(
                      //           child: OdDocText(
                      //             text: "Continue with X",
                      //             clrtxt: Color(0xff333333),
                      //             fontsize: 15,
                      //             fontweight: FontWeight.w500,
                      //             fontfamily: "Poppins",
                      //           ),
                      //         ),
                      //       ],
                      //     ),
                      //   ),
                      // ),
                    ],
                  ),
                ),
                // SizedBox(
                //   height: MediaQuery.sizeOf(context).height * 0.02,
                // ),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    OdDocText(
                      textAlign: TextAlign.left,
                      fontsize: 8,
                      fontweight: FontWeight.w400,
                      text: "By continuing, you agree to our",
                      clrtxt: Color(0xff333333),
                    ),
                    OdDocText(
                      fontsize: 8,
                      text: " Terms and Conditions",
                      clrtxt: Color(0xff24B0FF),
                      fontweight: FontWeight.w400,
                    ),
                    OdDocText(
                      fontsize: 8,
                      text: " and ",
                      fontfamily: "Poppins",
                      fontweight: FontWeight.w400,
                      clrtxt: Color(0xff333333),
                    ),
                    OdDocText(
                      fontsize: 8,
                      text: "Privacy Policy",
                      clrtxt: Color(0xff24B0FF),
                      fontweight: FontWeight.w400,
                    )
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
