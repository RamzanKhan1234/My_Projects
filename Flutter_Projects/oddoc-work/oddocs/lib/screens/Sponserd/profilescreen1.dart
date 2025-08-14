// ignore_for_file: prefer_const_constructors, must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:oddoc/cubit/auth/authcubit_cubit.dart';
// import 'package:fluttertoast/fluttertoast.dart';
import 'package:oddoc/cubit/profile/profilecubit_cubit.dart';
import 'package:oddoc/cubit/suponsered/suposered_cubit.dart';
import 'package:oddoc/cubit/suponsered/suposered_state.dart';
import 'package:oddoc/custom_widgets/ProFileContant/probutton.dart';
import 'package:oddoc/custom_widgets/ProFileContant/profileheading.dart';
import 'package:oddoc/custom_widgets/ProFileContant/protext.dart';
import 'package:oddoc/custom_widgets/ProFileContant/protextfeild.dart';
import 'package:oddoc/custom_widgets/ProFileContant/textfeildheading.dart';
import 'package:oddoc/custom_widgets/arrowbtn.dart';
import 'package:oddoc/screens/Profilecreation/profilecreationi.dart';

class ProFileScreen1 extends StatefulWidget {
  const ProFileScreen1({super.key});

  @override
  State<ProFileScreen1> createState() => _ProFileScreen1State();
}

class _ProFileScreen1State extends State<ProFileScreen1> {
  TextEditingController suponserdc = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<AuthcubitCubit>().storeToken();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfilecubitCubit, ProfilecubitState>(
      builder: (context, state) {
        return Scaffold(
          body: SingleChildScrollView(
            child: SafeArea(
              child: Column(
                children: [
                  CircileBtn(
                    onpress: () {
                      Navigator.pop(context);
                    },
                  ),
                  LinearProgressIndicator(
                    value: 0,
                    minHeight: MediaQuery.sizeOf(context).height * 0.008,
                    color: const Color(0xff24B0FF),
                    // valueColor: Colors.deepPurple,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 10, right: 10),
                    child: Column(
                      children: [
                        const SizedBox(
                          height: 30,
                        ),
                        const ProHeadings(
                          text: "What is the username of your sponsor?",
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        const ProText(
                          text:
                              "Please enter the username of your sponsor in the field below",
                        ),
                        const SizedBox(
                          height: 30,
                        ),
                        const Align(
                          alignment: Alignment.bottomLeft,
                          child: ProTextFeildHeading(
                            text: "Sponsor",
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        ProTextFormFeild(
                          controller: suponserdc,
                          text: "@username",
                        ),
                        SizedBox(
                          height: MediaQuery.sizeOf(context).height * 0.43,
                        ),
                        BlocBuilder<SuposeredCubit, SuposeredState>(
                          builder: (context, state) {
                            if (state is SuposeredLoadingState) {
                              return CircularProgressIndicator();
                            } else if (state is SuposeredLoadedState) {
                              return Text("you are login");
                            } else if (state is SuposeredErrorgState) {
                              return InkWell(
                                onTap: () {
                                  // context.read<AuthcubitCubit>().storeToken();
                                  context
                                      .read<SuposeredCubit>()
                                      .suponsere(suponserdc.text, context);
                                  // context.read<SuposeredCubit>().checknameimage();
                                },
                                child: ProButton(
                                  text: "Continue",
                                  clr: Color(0xff24B0FF),
                                  clrtext: Color(0xffFFFFFF),
                                ),
                              );
                            } else {
                              return InkWell(
                                onTap: () {
                                  // context.read<AuthcubitCubit>().storeToken();
                                  context
                                      .read<SuposeredCubit>()
                                      .suponsere(suponserdc.text, context);
                                  // context.read<SuposeredCubit>().checknameimage();
                                },
                                child: ProButton(
                                  text: "Continue",
                                  clr: Color(0xff24B0FF),
                                  clrtext: Color(0xffFFFFFF),
                                ),
                              );
                            }
                          },
                        ),

                        SizedBox(
                          height: MediaQuery.sizeOf(context).height * 0.01,
                        ),
                        ElevatedButton(
                            onPressed: () {
                              context.read<AuthcubitCubit>().storeToken();
                              // context.read<SuposeredCubit>().checknameimage();
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => ProfileScreen2()));
                            },
                            child: Text("skip"))
                        // BlocBuilder<SuposeredCubit, SuposeredState>(
                        //   builder: (context, state) {
                        //     return ProTxtBtn(
                        //       onpress: () {
                        //         if (state is SuposeredUserName) {
                        //           SuposeredCubit().getname(state.username);
                        //         }
                        //       },
                        //       text: "skip",
                        //     );
                        //   },
                        // )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
