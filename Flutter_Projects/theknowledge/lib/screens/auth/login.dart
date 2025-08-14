import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/customwidget/custombutton.dart';
import 'package:theknowledge/customwidget/customtextformfeild.dart';
import 'package:theknowledge/screens/students/dashboard/dashboardi.dart';
import 'package:theknowledge/screens/teachers/teacherprofile/profilei.dart';
import 'package:theknowledge/utills/utills.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailc = TextEditingController();

  final TextEditingController passwordc = TextEditingController();

  @override
  Widget build(BuildContext context) {
    List<String> imagespath = [
      "assets/images/login/logini.png",
      "assets/images/login/loginii.png",
      "assets/images/login/loginiii.png",
      "assets/images/login/loginvi.png",
      "assets/images/login/loginvii.png",
      "assets/images/login/loginviii.png",
    ];
    final utils = Utils(context);
    return Scaffold(
      body: SafeArea(
        child: Container(
          color: const Color.fromARGB(255, 251, 235, 230),
          height: utils.height(context, 1),
          width: utils.width(context, 1),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment.center, // Center login content
              children: [
                const Text(
                  "Login",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                    fontSize: 60,
                  ),
                ),
                SizedBox(
                  height: Utils(context).height(context, 0.07),
                ),
                CarouselSlider(
                  items: imagespath.map((imagePath) {
                    return Builder(
                      builder: (BuildContext context) => Image.asset(
                        imagePath,
                        fit: BoxFit.cover, // Adjust image fit as needed
                        width: MediaQuery.of(context).size.width, // Full-width
                        height: 200, // Or adjust height as desired
                      ),
                    );
                  }).toList(),
                  options: CarouselOptions(
                    autoPlay: true, // Enable autoplay if desired
                    aspectRatio: 2.0, // Adjust aspect ratio for aesthetics
                    enlargeCenterPage: true, // Enlarge center image (optional)
                    viewportFraction: 0.8, // Visible portion of each slide
                  ),
                ),
                SizedBox(
                  height: Utils(context).height(context, 0.05),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 10, right: 10),
                  child: Column(
                    children: [
                      customTextFormFeild(
                        context: context,
                        labletext: "email",
                        controller: emailc,
                      ),
                      SizedBox(
                        height: Utils(context).height(context, 0.01),
                      ),
                      customTextFormFeild(
                        context: context,
                        labletext: "password",
                        controller: passwordc,
                      ),
                      SizedBox(
                        height: Utils(context).height(context, 0.07),
                      ),
                      BlocBuilder<AuthCubit, ApiState>(
                        builder: (context, state) {
                          if (state.isLoadingLogin) {
                            return const CircularProgressIndicator();
                          } else if (state.errorLogin != null) {
                            return custombutton(
                                context, "Error : ${state.errorLogin}");
                          } else if (state.loginData != null) {
                            if (state.loginData!.message != null) {
                              return custombutton(
                                  context, "Incorrect Email or Password");
                            } else if (state.loginData!.user!.usertype ==
                                "student") {
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (_) => const DashBoardI()));
                              });
                            } else if (state.loginData!.user!.usertype ==
                                "teacher") {
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (_) => const TeacherProfileI()));
                              });
                            }
                          }
                          return InkWell(
                            onTap: () {
                              context.read<AuthCubit>().userLogin(
                                    emailc.text,
                                    passwordc.text,
                                  );
                            },
                            child: custombutton(context, "Login"),
                          );
                        },
                      ),
                      SizedBox(
                        height: Utils(context).height(context, 0.01),
                      ),
                      custombutton(context, "Signup"),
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
