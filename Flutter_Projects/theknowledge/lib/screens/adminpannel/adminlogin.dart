import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:theknowledge/cubit/auth_cubit/auth_cubit.dart";
import "package:theknowledge/cubit/auth_cubit/auth_state.dart";
import "package:theknowledge/customwidget/adminbtn.dart";
import "package:theknowledge/customwidget/customtextformfeild.dart";
import "package:theknowledge/customwidget/dashboardiheading.dart";
import "package:theknowledge/screens/adminpannel/adminhome/admhome.dart";
import "package:theknowledge/utills/utills.dart";

class AdminLoginScreen extends StatelessWidget {
  AdminLoginScreen({super.key});

  final TextEditingController emailC = TextEditingController();
  final TextEditingController passwrodC = TextEditingController();

  @override
  Widget build(BuildContext context) {
    emailC.text = 'aqib@gmail.com';
    passwrodC.text = 'pakistan123';
    print('hello');
    final utils = Utils(context);
    return Scaffold(
      body: SafeArea(
        child: Container(
          height: utils.height(context, 1),
          width: utils.width(context, 1),
          decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage(
              "assets/images/login/logini.png",
            )),
          ),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.only(left: 10, right: 10),
              child: Column(
                children: [
                  SizedBox(
                    height: utils.height(context, 0.03),
                  ),
                  Center(
                    child: dashBoardIHeading(
                      context: context,
                      text: "Admin Panel",
                    ),
                  ),
                  SizedBox(
                    height: utils.height(context, 0.3),
                  ),
                  Align(
                    alignment: Alignment.topRight,
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 239, 215, 223),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          children: [
                            dashBoardIHeading(
                              context: context,
                              text: "Admin Login",
                            ),
                            SizedBox(
                              height: utils.height(context, 0.05),
                            ),
                            SizedBox(
                              width: utils.width(context, 0.3),
                              child: customTextFormFeild(
                                  context: context,
                                  labletext: "Admin Email",
                                  controller: emailC),
                            ),
                            SizedBox(
                              height: utils.height(context, 0.01),
                            ),
                            SizedBox(
                              width: utils.width(context, 0.3),
                              child: customTextFormFeild(
                                  context: context,
                                  labletext: "Password",
                                  controller: passwrodC),
                            ),
                            SizedBox(
                              height: utils.height(context, 0.01),
                            ),
                            BlocBuilder<AuthCubit, ApiState>(
                                builder: (context, state) {
                              if (state.isLoadingAdminLogin) {
                                return const SizedBox(
                                  width: 100,
                                  child: Center(
                                      child: CircularProgressIndicator()
                                      // ApiRepository().adminLoing('pak', 'pak123');

                                      ),
                                );
                              } else if (state
                                      .adminLoginData?.admindet?.success ==
                                  false) {
                                WidgetsBinding.instance
                                    .addPostFrameCallback((_) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content:
                                          Text('Password or email invalled'),
                                      duration: Duration(
                                        seconds: 4,
                                      ),
                                    ),
                                  );
                                });
                              } else if (state
                                      .adminLoginData?.admindet?.success ==
                                  true) {
                                WidgetsBinding.instance
                                    .addPostFrameCallback((_) {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => const AdminHome(),
                                    ),
                                  );
                                });
                                return Container(
                                  child: adminbtn(
                                    context: context,
                                    text: "Logedin",
                                  ),
                                );
                              }
                              return InkWell(
                                onTap: () {
                                  if (!emailC.text.contains('@gmail.com')) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                          'must be use @gmail.com',
                                        ),
                                        duration: Duration(
                                          seconds: 4,
                                        ),
                                      ),
                                    );
                                  } else if (passwrodC.text.length < 8) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                            'password must contain atleast 9 digit'),
                                        duration: Duration(
                                          seconds: 4,
                                        ),
                                      ),
                                    );
                                  } else {
                                    context.read<AuthCubit>().adminLoing(
                                        emailC.text, passwrodC.text);
                                  }
                                  // ApiRepository().adminLoing('pak', 'pak123');
                                },
                                child: adminbtn(
                                  context: context,
                                  text: "Login",
                                ),
                              );
                            }),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
