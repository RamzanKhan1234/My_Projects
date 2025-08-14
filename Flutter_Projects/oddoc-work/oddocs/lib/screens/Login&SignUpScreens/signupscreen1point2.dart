import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:oddoc/cubit/auth/authcubit_cubit.dart';
import 'package:oddoc/custom_widgets/arrowbtn.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';
import 'package:oddoc/custom_widgets/oddoctextformfeild.dart';

class SignupScreen1point2 extends StatefulWidget {
  const SignupScreen1point2({super.key});

  @override
  State<SignupScreen1point2> createState() => _SignupScreen1point2State();
}

class _SignupScreen1point2State extends State<SignupScreen1point2> {
  TextEditingController uniqueusernamec = TextEditingController();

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
                SingleChildScrollView(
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
                              text: "Create a unique username",
                              fontfamily: "",
                              fontsize: 14,
                              fontweight: FontWeight.w400,
                              clrtxt: Color(0xff000000),
                            ),
                            SizedBox(
                              height: MediaQuery.sizeOf(context).height * 0.02,
                            ),
                            const Align(
                              alignment: Alignment.bottomLeft,
                              child: Padding(
                                padding: EdgeInsets.only(left: 19),
                                child: OdDocText(
                                  text: "Username",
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
                                  controller: uniqueusernamec,
                                  text: "example123",
                                ),
                              ),
                            ),
                            SizedBox(
                              height: MediaQuery.sizeOf(context).height * 0.02,
                            ),
                            BlocBuilder<AuthcubitCubit, AuthcubitState>(
                              builder: (context, state) {
                                if (state is SignupLoading) {
                                  return const CircularProgressIndicator();
                                } else if (state is SignupLoading) {
                                  InkWell(
                                    onTap: () {
                                      context
                                          .read<AuthcubitCubit>()
                                          .userRegistration(
                                              uniqueusernamec.text, context);
                                      context
                                          .read<AuthcubitCubit>()
                                          .emailpasswrodcheck();
                                    },
                                    child: Card(
                                      elevation: 5,
                                      child: InkWell(
                                        onTap: () {
                                          context
                                              .read<AuthcubitCubit>()
                                              .userRegistration(
                                                  uniqueusernamec.text,
                                                  context);
                                          context
                                              .read<AuthcubitCubit>()
                                              .emailpasswrodcheck();
                                        },
                                        child: Container(
                                          height: MediaQuery.sizeOf(context)
                                                  .height *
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
                                      ),
                                    ),
                                  );
                                }
                                return InkWell(
                                  child: Card(
                                    elevation: 5,
                                    child: InkWell(
                                      onTap: () {
                                        context
                                            .read<AuthcubitCubit>()
                                            .userRegistration(
                                                uniqueusernamec.text, context);
                                        context
                                            .read<AuthcubitCubit>()
                                            .emailpasswrodcheck();
                                      },
                                      child: Container(
                                        height:
                                            MediaQuery.sizeOf(context).height *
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
                                    ),
                                  ),
                                );
                              },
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
                                  width:
                                      MediaQuery.sizeOf(context).width * 0.36,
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
                                  width:
                                      MediaQuery.sizeOf(context).width * 0.36,
                                  color: const Color(0xff666666),
                                ),
                              ],
                            ),
                            SizedBox(
                              height: MediaQuery.sizeOf(context).height * 0.03,
                            ),
                            // Padding(
                            //   padding:
                            //       const EdgeInsets.only(left: 10, right: 10),
                            //   child: Container(
                            //     height:
                            //         MediaQuery.sizeOf(context).height * 0.051,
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
                            //                 MediaQuery.sizeOf(context).width *
                            //                     0.02,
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
                            //   padding:
                            //       const EdgeInsets.only(left: 10, right: 10),
                            //   child: Container(
                            //     height:
                            //         MediaQuery.sizeOf(context).height * 0.051,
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
                            //           width: MediaQuery.sizeOf(context).width *
                            //               0.02,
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
                      SizedBox(
                        height: MediaQuery.sizeOf(context).height * 0.02,
                      ),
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}
