// ignore_for_file: unused_import, prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:oddoc/cubit/profile/profilecubit_cubit.dart';
import 'package:oddoc/custom_widgets/ProFileContant/probutton.dart';
import 'package:oddoc/custom_widgets/ProFileContant/profileheading.dart';
import 'package:oddoc/custom_widgets/ProFileContant/protext.dart';
import 'package:oddoc/custom_widgets/ProFileContant/protextfeild.dart';
import 'package:oddoc/custom_widgets/ProFileContant/textfeildheading.dart';
import 'package:oddoc/custom_widgets/arrowbtn.dart';
import 'package:oddoc/screens/Profilecreation/linerprocessindicator.dart';
import 'package:oddoc/screens/Profilecreation/profilecreationII.dart';
import 'package:oddoc/screens/Sponserd/profilescreen1.dart';
import 'package:oddoc/screens/Sponserd/profilescreen1point2.dart';
import 'package:oddoc/screens/Sponserd/profilescreen1point3.dart';

class ProfileScreen2 extends StatefulWidget {
  const ProfileScreen2({super.key});

  @override
  State<ProfileScreen2> createState() => _ProfileScreen2State();
}

class _ProfileScreen2State extends State<ProfileScreen2> {
  TextEditingController firstnamec = TextEditingController();

  TextEditingController middlenamec = TextEditingController();

  TextEditingController lastnamec = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              CircileBtn(
                onpress: () {
                  Navigator.pop(context);
                },
              ),
              CustomLinearProgressIndicatorProfileCreation(
                currentPage: 1,
                totalPages: 5,
              ),
              // LinearProgressIndicator(
              //   value: 0.2,
              //   minHeight: MediaQuery.sizeOf(context).height * 0.008,
              //   color: const Color(0xff24B0FF),
              //   // valueColor: Colors.deepPurple,
              // ),
              Padding(
                padding: const EdgeInsets.only(left: 10, right: 10),
                child: Column(
                  children: [
                    const SizedBox(
                      height: 30,
                    ),
                    const ProHeadings(
                      text: "Welcome to OdShare! What is your name?",
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    const ProText(
                      text:
                          "Make sure it matches your passport or government ID card.",
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    const Align(
                      alignment: Alignment.bottomLeft,
                      child: ProTextFeildHeading(
                        text: "First name",
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    ProTextFormFeild(
                      controller: firstnamec,
                      text: "Enter your first name",
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.01,
                    ),
                    const Align(
                      alignment: Alignment.bottomLeft,
                      child: ProTextFeildHeading(
                        text: "Middle name (optional)",
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    ProTextFormFeild(
                      controller: middlenamec,
                      text: "Enter your middle name",
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.02,
                    ),
                    const Align(
                      alignment: Alignment.bottomLeft,
                      child: ProTextFeildHeading(
                        text: "Last name",
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    ProTextFormFeild(
                      controller: lastnamec,
                      text: "Enter your Last name",
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.234,
                    ),
                    BlocBuilder<ProfilecubitCubit, ProfilecubitState>(
                      builder: (context, state) {
                        return InkWell(
                          onTap: () {
                            context.read<ProfilecubitCubit>().checktoken();
                            context.read<ProfilecubitCubit>().userPofilev(
                                firstnamec.text,
                                middlenamec.text,
                                lastnamec.text,
                                context);
                            // Navigator.push(
                            //   context,
                            //   MaterialPageRoute(
                            //     builder: (_) => ProFileScreen3(),
                            //   ),
                            // );
                          },
                          child: const ProButton(
                            text: "Continue",
                            clr: Color(0xff24B0FF),
                            clrtext: Color(0xffFFFFFF),
                          ),
                        );
                      },
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.01,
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
