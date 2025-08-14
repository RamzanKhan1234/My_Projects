// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:oddoc/cubit/suponsered/suposered_cubit.dart';
import 'package:oddoc/cubit/suponsered/suposered_state.dart';
import 'package:oddoc/custom_widgets/ProFileContant/probutton.dart';
import 'package:oddoc/custom_widgets/ProFileContant/profileheading.dart';
import 'package:oddoc/custom_widgets/ProFileContant/protext.dart';
import 'package:oddoc/custom_widgets/ProFileContant/protxtbtn.dart';
import 'package:oddoc/custom_widgets/ProFileContant/textfeildheading.dart';
import 'package:oddoc/custom_widgets/arrowbtn.dart';
import 'package:oddoc/screens/Sponserd/profilescreen1point3.dart';

class ProfileScreen1Pont1 extends StatefulWidget {
  const ProfileScreen1Pont1({super.key});

  @override
  State<ProfileScreen1Pont1> createState() => _ProfileScreen1Pont1State();
}

class _ProfileScreen1Pont1State extends State<ProfileScreen1Pont1> {
  TextEditingController varifysupponserc = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<SuposeredCubit>().secondpage();
    context.read<SuposeredCubit>().storesponsername();
  }

  @override
  Widget build(BuildContext context) {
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
                    const Align(
                      alignment: Alignment.bottomLeft,
                      child: ProHeadings(
                        text: "Verify your sponser",
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    const ProText(
                      text:
                          "Please enter the username of your sponser in the field below",
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    const Align(
                      alignment: Alignment.bottomLeft,
                      child: ProTextFeildHeading(
                        text: "Sponser",
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    // Container(
                    //   height: 200,
                    //   width: 200,
                    //   child: Image.network(
                    //     "http://odservices.oddial.com/profiledetail/assets/image/appcard/01072024111453659a87ad03101.jpg",
                    //     fit: BoxFit.fill,
                    //   ),
                    //   decoration: BoxDecoration(
                    //     shape: BoxShape.circle,
                    //   ),
                    // ),
                    Container(
                      height: MediaQuery.sizeOf(context).height * 0.4,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: BlocBuilder<SuposeredCubit, SuposeredState>(
                        builder: (context, state) {
                          if (state is SuponseredUserName) {
                            String? suponserdname = state.fullname;
                            print("store here: $suponserdname");
                            return Column(
                              children: [
                                Container(
                                  color: const Color(0xffEBF7FF),
                                  width: double.infinity,
                                  child: Text(
                                    suponserdname.toString(),
                                    style: const TextStyle(
                                        color: Color(0xff34AC31), fontSize: 24),
                                  ),
                                ),
                                // Constants().heightboxconstant(context, 0.05),
                                const SizedBox(
                                  height: 29,
                                ),
                                Container(
                                  height:
                                      MediaQuery.sizeOf(context).height * 0.25,
                                  width:
                                      MediaQuery.sizeOf(context).height * 0.25,
                                  decoration: BoxDecoration(
                                    // ?color: Colors.black,
                                    shape: BoxShape.circle,
                                    image: DecorationImage(
                                        image: NetworkImage(state.networkimg),
                                        fit: BoxFit.fill),
                                  ),
                                  // child: Image.network(
                                  //   state.networkimg,
                                  //   fit: BoxFit.fill,
                                  // ),
                                ),
                              ],
                            );
                          } else {
                            return const Text("Not Found",
                                style: TextStyle(
                                    color: Colors.black, fontSize: 24));
                          }
                        },
                      ),
                    ),
                    // BlocBuilder<SuposeredCubit, SuposeredState>(
                    //   builder: (context, state) {
                    //     String? contrl = (state is SuponseredUserName)
                    //         ? state.username.toString()
                    //         : "@adnan.dogar";

                    //     varifysupponserc.text = contrl;

                    //     return ProTextFormFeild(
                    //       controller: varifysupponserc,
                    //       text: "@adnan.dogar",
                    //     );
                    //   },
                    // ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.15,
                    ),

                    // BlocBuilder<SuposeredCubit, SuposeredState>(
                    //     builder: (context, state) {
                    //   if (state is SuposeredPictureState) {
                    //     String networkimage = state.picturt.toString();
                    //     return SizedBox(
                    //       height: 200,
                    //       width: 200,
                    //       child: Image.network(
                    //         networkimage,
                    //         fit: BoxFit.fill,
                    //       ),
                    //     );
                    //   } else {
                    //     return Container(
                    //       height: 200,
                    //       width: 200,
                    //       color: Colors.pink,
                    //       child: const Text(
                    //         "picutre do not show",
                    //       ),
                    //     );
                    //   }
                    // }),

                    InkWell(
                      // onTap: () {
                      //   BlocBuilder<ProfilecubitCubit, ProfilecubitState>(
                      //     builder: (context, state) {
                      //       if (state is ProfilecubitLoading) {
                      //         return const CircularProgressIndicator();
                      //       } else if (state is ProfilecubitLoaded) {
                      //         return const Text("loaded");
                      //       } else if (state is ProfilecubitError) {
                      //         return const Text(
                      //             "Error please fill all the feilds");
                      //       } else {
                      //         return const ProButton(
                      //           text: "Continue",
                      //           clr: Color(0xff24B0FF),
                      //           clrtext: Color(0xffFFFFFF),
                      //         );
                      //       }
                      //     },
                      //   );
                      //   context
                      //       .read<ProfilecubitCubit>()
                      //       .userProfileII(varifysupponserc.text, context);
                      // },

                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ProflieScreen1Point3(),
                          ),
                        );
                      },

                      child: const ProButton(
                        text: "Confirm Sponser",
                        clr: Color(0xff24B0FF),
                        clrtext: Color(0xffFFFFFF),
                      ),
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.01,
                    ),
                    ProTxtBtn(
                      onpress: () {},
                      text: "skip",
                    )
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
