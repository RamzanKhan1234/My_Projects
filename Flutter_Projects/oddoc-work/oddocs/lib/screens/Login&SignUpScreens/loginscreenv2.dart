import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:oddoc/cubit/auth/authcubit_cubit.dart';
import 'package:oddoc/custom_widgets/LoginContant/buttonlas.dart';
import 'package:oddoc/custom_widgets/arrowbtn.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';
import 'package:oddoc/custom_widgets/oddoctextformfeild.dart';
import 'package:oddoc/screens/Login&SignUpScreens/signupscreen1.dart';
import 'package:oddoc/screens/Login&SignUpScreens/signupscreenforget.dart';

class LoginScreenV2 extends StatefulWidget {
  const LoginScreenV2({
    super.key,
  });

  @override
  State<LoginScreenV2> createState() => _LoginScreenV2State();
}

class _LoginScreenV2State extends State<LoginScreenV2> {
  TextEditingController emailc = TextEditingController();
  TextEditingController passwordc = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height,
          width: MediaQuery.sizeOf(context).width,
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    CircileBtn(onpress: () {
                      Navigator.pop(context);
                    }),
                    const OdDocText(
                      text: "Login to OdDoc",
                      fontfamily: "Poppins",
                      fontsize: 26,
                      fontweight: FontWeight.w500,
                      clrtxt: Color(0xff333333),
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.05,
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
                    // TextFormField(
                    //   controller: emailc,
                    // ),
                    // TextFormField(
                    //   controller: passwordc,
                    // ),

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
                          controller: emailc,
                          text: "Enter your email address",
                        ),
                      ),
                    ),
                    const Align(
                      alignment: Alignment.bottomLeft,
                      child: Padding(
                        padding: EdgeInsets.only(left: 19),
                        child: OdDocText(
                          text: "Password",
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
                          controller: passwordc,
                          text: "Enter your password",
                          icon: const Icon(Icons.visibility),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.001,
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const SingUpScreenForget()));
                      },
                      child: const Padding(
                        padding: EdgeInsets.only(right: 14),
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: OdDocText(
                            text: "Forgot Password?",
                            clrtxt: Color(0xff24B0FF),
                            fontfamily: 'Poppins',
                            fontsize: 10,
                            fontweight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.02,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(left: 10, right: 10),
                      child: BlocBuilder<AuthcubitCubit, AuthcubitState>(
                        builder: (context, state) {
                          if (state is LoginLoading) {
                            return const CircularProgressIndicator();
                          } else if (state is LoginLoaded) {
                            return InkWell(
                              onTap: () {
                                context.read<AuthcubitCubit>().userLogin(
                                    emailc.text, passwordc.text, context);
                                context.read<AuthcubitCubit>().storeToken();
                              },
                              child: const Card(
                                elevation: 5,
                                child: ButtonLAS(
                                  text: "Login",
                                ),
                              ),
                            );
                          } else if (state is Loginerror) {
                            return const Text(
                                "Error please fill all the feilds");
                          } else {
                            return InkWell(
                              onTap: () {
                                context.read<AuthcubitCubit>().userLogin(
                                    emailc.text, passwordc.text, context);
                                context.read<AuthcubitCubit>().storeToken();
                              },
                              child: const Card(
                                elevation: 5,
                                child: ButtonLAS(
                                  text: "Login",
                                ),
                              ),
                            );
                          }
                        },
                      ),

                      // AuthcubitCubit()
                      //     .usercheck(emailc.text, passwordc.text);
                      // context.read<AuthcubitCubit>().userLogin(
                      //       emailc.text,
                      //       passwordc.text,
                      // );
                      // Navigator.push(
                      //     context,
                      //     MaterialPageRoute(
                      //         builder: (_) => SignUpScreen1()));

                      // onTap: () {
                      //   Navigator.push(
                      //     context,
                      //     MaterialPageRoute(
                      //       builder: (_) => SignUpScreen1(),
                      //     ),
                      //   );
                      // },

                      // state is LoginLoading
                      //     ? CircularProgressIndicator()
                      // :
                    ),

                    // InkWell(
                    //   onTap: (){
                    //     Navigator.push(context, MaterialPageRoute(builder: (_) profilescreen))
                    //   },
                    //   child: Card(
                    //     elevation: 5,
                    //     child: ButtonLAS(
                    //       text: "Login",
                    //     ),
                    //   ),
                    // ),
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
                          clrtxt: Colors.black,
                          fontfamily: "Poppins",
                          fontweight: FontWeight.w400,
                          text: "or",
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
                    Padding(
                      padding: const EdgeInsets.only(left: 10, right: 10),
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const SignUpScreen1(),
                            ),
                          );
                        },
                        child: Container(
                          height: MediaQuery.sizeOf(context).height * 0.051,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(
                              color: Colors.black,
                              width: 1,
                            ),
                          ),
                          child: const Center(
                            child: OdDocText(
                              text: "Sign up",
                              clrtxt: Color(0xff24B0FF),
                              fontsize: 15,
                              fontweight: FontWeight.w500,
                              fontfamily: "Poppins",
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.012,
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
                    //             width: MediaQuery.sizeOf(context).width * 0.02,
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
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.012,
                    ),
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
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.012,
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
                    //         // const Center(
                    //         //   child: OdDocText(
                    //         //     text: "Continue with X",
                    //         //     clrtxt: Color(0xff333333),
                    //         //     fontsize: 15,
                    //         //     fontweight: FontWeight.w500,
                    //         //     fontfamily: "Poppins",
                    //         //   ),
                    //         // ),
                    //       ],
                    //     ),
                    //   ),
                    // ),
                  ],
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
        ),
      ),
    );
  }
}

//  Padding(
//                       padding: const EdgeInsets.only(
//                         left: 13,
//                         right: 13,
//                         top: 8,
//                         bottom: 8,
//                       ),
//                       child: Container(
//                         color: const Color(0xffEBF7FF),
//                         child: BlocBuilder<CustomcontrollerCubit,
//                             CustomcontrollerState>(
//                           builder: (context, state) {
//                             if (state is CustomcontrollerLoaded) {
//                               return Column(
//                                 children: [
//                                   OdDocTextFormFeild(
//                                     controller: state.emailcontroller,
//                                     text: "Enter your email address",
//                                   ),
//                                   SizedBox(
//                                     height: 15,
//                                   ),
//                                   Text(
//                                     "hello : ${state.emailcontroller}",
//                                     style: TextStyle(
//                                         fontSize: 16, color: Colors.black),
//                                   ),
//                                 ],
//                               );
//                             } else {
//                               return

//                                OdDocTextFormFeild(
//                                 controller: TextEditingController(),
//                                 text: "Enter your email address",
//                               );
//                             }
//                           },
//                         ),
//                       ),
//                     ),

// class LoginScreenV2 extends StatelessWidget {
//   const LoginScreenV2({
//     super.key,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: SizedBox(
//           height: MediaQuery.sizeOf(context).height,
//           width: MediaQuery.sizeOf(context).width,
//           child: SingleChildScrollView(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 Column(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     CircileBtn(onpress: () {
//                       Navigator.pop(context);
//                     }),
//                     const OdDocText(
//                       text: "Login to OdDoc",
//                       fontfamily: "Poppins",
//                       fontsize: 26,
//                       fontweight: FontWeight.w500,
//                       clrtxt: Color(0xff333333),
//                     ),
//                     SizedBox(
//                       height: MediaQuery.sizeOf(context).height * 0.05,
//                     ),
//                     const Align(
//                       alignment: Alignment.bottomLeft,
//                       child: Padding(
//                         padding: EdgeInsets.only(left: 19),
//                         child: OdDocText(
//                           text: "Email",
//                           clrtxt: Color(0xff333333),
//                           fontfamily: 'Poppins',
//                           fontsize: 15,
//                           fontweight: FontWeight.w500,
//                         ),
//                       ),
//                     ),
//                     // TextFormField(
//                     //   controller: emailc,
//                     // ),
//                     // TextFormField(
//                     //   controller: passwordc,
//                     // ),

//                     Padding(
//                       padding: const EdgeInsets.only(
//                         left: 13,
//                         right: 13,
//                         top: 8,
//                         bottom: 8,
//                       ),
//                       child: Container(
//                         color: const Color(0xffEBF7FF),
//                         child: OdDocTextFormFeild(
//                           text: "Enter your email address",
//                         ),
//                       ),
//                     ),
//                     const Align(
//                       alignment: Alignment.bottomLeft,
//                       child: Padding(
//                         padding: EdgeInsets.only(left: 19),
//                         child: OdDocText(
//                           text: "Password",
//                           clrtxt: Color(0xff333333),
//                           fontfamily: 'Poppins',
//                           fontsize: 15,
//                           fontweight: FontWeight.w500,
//                         ),
//                       ),
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.only(
//                         left: 13,
//                         right: 13,
//                         top: 8,
//                         bottom: 8,
//                       ),
//                       child: Container(
//                         color: const Color(0xffEBF7FF),
//                         child: OdDocTextFormFeild(
//                           text: "Enter your password",
//                           icon: const Icon(Icons.visibility),
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       height: MediaQuery.sizeOf(context).height * 0.001,
//                     ),
//                     const Padding(
//                       padding: EdgeInsets.only(right: 14),
//                       child: Align(
//                         alignment: Alignment.centerRight,
//                         child: OdDocText(
//                           text: "Forgot Password?",
//                           clrtxt: Color(0xff24B0FF),
//                           fontfamily: 'Poppins',
//                           fontsize: 10,
//                           fontweight: FontWeight.w400,
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       height: MediaQuery.sizeOf(context).height * 0.02,
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.only(left: 10, right: 10),
//                       child: BlocBuilder<AuthcubitCubit, AuthcubitState>(
//                         builder: (context, state) {
//                           return const InkWell(
//                             child: Card(
//                               elevation: 5,
//                               child: ButtonLAS(
//                                 text: "Login",
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//                     SizedBox(
//                       height: MediaQuery.sizeOf(context).height * 0.03,
//                     ),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Container(
//                           color: const Color(0xff666666),
//                           height: 1,
//                           width: MediaQuery.sizeOf(context).width * 0.36,
//                         ),
//                         const SizedBox(
//                           width: 15,
//                         ),
//                         const OdDocText(
//                           fontsize: 18,
//                           clrtxt: Colors.black,
//                           fontfamily: "Poppins",
//                           fontweight: FontWeight.w400,
//                           text: "or",
//                         ),
//                         const SizedBox(
//                           width: 15,
//                         ),
//                         Container(
//                           height: 1,
//                           width: MediaQuery.sizeOf(context).width * 0.36,
//                           color: const Color(0xff666666),
//                         ),
//                       ],
//                     ),
//                     SizedBox(
//                       height: MediaQuery.sizeOf(context).height * 0.03,
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.only(left: 10, right: 10),
//                       child: InkWell(
//                         onTap: () {
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(
//                               builder: (_) => SignUpScreen1(),
//                             ),
//                           );
//                         },
//                         child: Container(
//                           height: MediaQuery.sizeOf(context).height * 0.051,
//                           width: double.infinity,
//                           decoration: BoxDecoration(
//                             color: Colors.white,
//                             border: Border.all(
//                               color: Colors.black,
//                               width: 1,
//                             ),
//                           ),
//                           child: const Center(
//                             child: OdDocText(
//                               text: "Sign up",
//                               clrtxt: Color(0xff24B0FF),
//                               fontsize: 15,
//                               fontweight: FontWeight.w500,
//                               fontfamily: "Poppins",
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       height: MediaQuery.sizeOf(context).height * 0.012,
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.only(left: 10, right: 10),
//                       child: Container(
//                         height: MediaQuery.sizeOf(context).height * 0.051,
//                         width: double.infinity,
//                         decoration: BoxDecoration(
//                           color: Colors.white,
//                           border: Border.all(
//                             color: Colors.black,
//                             width: 1,
//                           ),
//                         ),
//                         child: Center(
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Image.asset(
//                                 "Assets/images/google.png",
//                                 height: 30,
//                                 width: 30,
//                               ),
//                               SizedBox(
//                                 width: MediaQuery.sizeOf(context).width * 0.02,
//                               ),
//                               const OdDocText(
//                                 text: "Continue with Google",
//                                 clrtxt: Color(0xff333333),
//                                 fontsize: 15,
//                                 fontweight: FontWeight.w500,
//                                 fontfamily: "Poppins",
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       height: MediaQuery.sizeOf(context).height * 0.012,
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.only(left: 10, right: 10),
//                       child: Container(
//                         height: MediaQuery.sizeOf(context).height * 0.051,
//                         width: double.infinity,
//                         color: const Color(0xff1877F2),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Image.asset(
//                               "Assets/images/facebook_logo.png",
//                               height: 30,
//                               width: 30,
//                             ),
//                             SizedBox(
//                               width: MediaQuery.sizeOf(context).width * 0.02,
//                             ),
//                             const Center(
//                               child: OdDocText(
//                                 text: "Continue with Facebook",
//                                 clrtxt: Color(0xffFFFFFF),
//                                 fontsize: 15,
//                                 fontweight: FontWeight.w500,
//                                 fontfamily: "Poppins",
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                     SizedBox(
//                       height: MediaQuery.sizeOf(context).height * 0.012,
//                     ),
//                   ],
//                 ),
//                 SizedBox(
//                   height: MediaQuery.sizeOf(context).height * 0.02,
//                 ),
//                 const Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     OdDocText(
//                       textAlign: TextAlign.left,
//                       fontsize: 8,
//                       fontweight: FontWeight.w400,
//                       text: "By continuing, you agree to our",
//                       clrtxt: Color(0xff333333),
//                     ),
//                     OdDocText(
//                       fontsize: 8,
//                       text: " Terms and Conditions",
//                       clrtxt: Color(0xff24B0FF),
//                       fontweight: FontWeight.w400,
//                     ),
//                     OdDocText(
//                       fontsize: 8,
//                       text: " and ",
//                       fontfamily: "Poppins",
//                       fontweight: FontWeight.w400,
//                       clrtxt: Color(0xff333333),
//                     ),
//                     OdDocText(
//                       fontsize: 8,
//                       text: "Privacy Policy",
//                       clrtxt: Color(0xff24B0FF),
//                       fontweight: FontWeight.w400,
//                     )
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
