// ignore_for_file: prefer_const_constructors, unused_import

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:oddoc/cubit/auth/authcubit_cubit.dart';
import 'package:oddoc/cubit/datecubit/datecubit_cubit.dart';
import 'package:oddoc/cubit/profile/profilecubit_cubit.dart';
import 'package:oddoc/custom_widgets/ProFileContant/probutton.dart';
import 'package:oddoc/custom_widgets/ProFileContant/profileheading.dart';
import 'package:oddoc/custom_widgets/ProFileContant/protext.dart';
import 'package:oddoc/custom_widgets/ProFileContant/protextfeild.dart';
import 'package:oddoc/custom_widgets/ProFileContant/textfeildheading.dart';
import 'package:oddoc/custom_widgets/arrowbtn.dart';
import 'package:oddoc/screens/Profilecreation/linerprocessindicator.dart';
import 'package:oddoc/screens/Profilecreation/profilecreationII.dart';

class ProFileScreen4 extends StatefulWidget {
  const ProFileScreen4({super.key});

  @override
  State<ProFileScreen4> createState() => _ProFileScreen4State();
}

TextEditingController controllerdate = TextEditingController();
String datepicker = "";

class _ProFileScreen4State extends State<ProFileScreen4> {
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
                currentPage: 3,
                totalPages: 5,
              ),
              // LinearProgressIndicator(
              //   value: 0.4,
              //   minHeight: MediaQuery.sizeOf(context).height * 0.008,
              //   color: const Color(0xff24B0FF),
              //   // valueColor: Colors.deepPurple,
              // ),
              Padding(
                padding: const EdgeInsets.only(left: 15, right: 15),
                child: Column(
                  children: [
                    const SizedBox(
                      height: 30,
                    ),
                    const Align(
                      alignment: Alignment.bottomLeft,
                      child: ProHeadings(
                        text: "What is your date of birth?",
                      ),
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
                        text: "Date of birth",
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Container(
                      decoration: BoxDecoration(
                          color: Color(0xffEBF7FF),
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(width: 1, color: Colors.black)),
                      child: TextFormField(
                        controller: controllerdate,
                        readOnly: true,
                        style: TextStyle(color: Colors.black),
                        onTap: () async {
                          DateTime? pickedDate = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2101),
                          );
                          if (pickedDate != null) {
                            String formattedDate =
                                DateFormat('yyyy-MM-dd').format(pickedDate);
                            setState(() {
                              controllerdate.text = formattedDate;
                              datepicker = controllerdate.text;
                            });
                          }
                        },
                        decoration: InputDecoration(
                            hintText: "YYYY | MM | DD",
                            border: OutlineInputBorder(),
                            suffixIcon: Icon(Icons.calendar_month)),
                      ),
                    ),
                    // const ProTextFormFeild(
                    //   text:
                    //       "YYYY          |          MM          |         DD      ",
                    // ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.0025,
                    ),
                    const Align(
                      alignment: Alignment.bottomLeft,
                      child: ProText(
                        text: "year / month/ day",
                        clrtxt: Color(0xff24B0FF),
                        fontWeight: FontWeight.w300,
                        fontsize: 12,
                      ),
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.43,
                    ),
                    // BlocProvider(
                    //   create: (context) => DatecubitCubit(),
                    //   child: ElevatedButton(
                    //     onPressed: () {
                    //       context.read<DatecubitCubit>().getdate(datepicker);
                    //     },
                    //     child: Text("date"),
                    //   ),
                    // ),
                    BlocBuilder<ProfilecubitCubit, ProfilecubitState>(
                      builder: (context, state) {
                        return InkWell(
                          onTap: () {
                            context
                                .read<ProfilecubitCubit>()
                                .userProfilevii(datepicker, context);
                            // Navigator.push(
                            //   context,
                            //   MaterialPageRoute(
                            //     builder: (_) => ProFileScreen5(),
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
