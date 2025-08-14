// ignore_for_file: must_be_immutable, avoid_print, prefer_const_constructors

import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:oddoc/cubit/profile/profilecubit_cubit.dart';
import 'package:oddoc/custom_widgets/ProFileContant/probutton.dart';
import 'package:oddoc/custom_widgets/ProFileContant/profileheading.dart';
import 'package:oddoc/custom_widgets/ProFileContant/protext.dart';
import 'package:oddoc/custom_widgets/ProFileContant/textfeildheading.dart';
import 'package:oddoc/custom_widgets/arrowbtn.dart';
import 'package:oddoc/screens/Profilecreation/linerprocessindicator.dart';

class ProFileScreen3 extends StatefulWidget {
  const ProFileScreen3({super.key});

  @override
  State<ProFileScreen3> createState() => _ProFileScreen3State();
}

class _ProFileScreen3State extends State<ProFileScreen3> {
  // ignore: prefer_typing_uninitialized_variables
  var selectedcounrty;

  TextEditingController countryc = TextEditingController();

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
                currentPage: 2,
                totalPages: 5,
              ),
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
                        text: "What is your nationality?",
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
                        text: "Nationality",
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
                        onTap: () {
                          showCountryPicker(
                              context: context,
                              countryListTheme: const CountryListThemeData(
                                  flagSize: 50,
                                  textStyle: TextStyle(color: Colors.black),
                                  inputDecoration: InputDecoration(
                                    hintText: "search",
                                    labelText: "search the country",
                                  ),
                                  searchTextStyle:
                                      TextStyle(color: Colors.black)),
                              onSelect: (Country value) {
                                var countryname = value.name.toString();
                                print(value.countryCode.toString());
                                print(value.phoneCode.toString());
                                countryc.text = countryname;
                              });
                        },
                        readOnly: true,
                        style: TextStyle(color: Colors.black),
                        controller: countryc,
                        onChanged: (value) {
                          value = countryc.toString();
                        },
                        decoration: InputDecoration(
                          hintText: "Country / Region",
                          suffixIcon: const Icon(Icons.arrow_drop_down),
                          contentPadding:
                              EdgeInsets.only(left: 7, top: 12, bottom: 12),
                          // border:  OutlineInputBorder(),
                        ),
                      ),
                    ),
                    // const ProTextFormFeild(
                    //   text: "Country / Region",
                    //   icon: Icon(Icons.arrow_drop_down),
                    // ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.0065,
                    ),
                    Row(
                      children: [
                        const ProText(
                          text: "You may want to choose",
                          clrtxt: Color(0xff4D4D4D),
                          fontWeight: FontWeight.w300,
                          fontsize: 12,
                        ),
                        SizedBox(
                          width: MediaQuery.sizeOf(context).width * 0.015,
                        ),
                        Image.asset("Assets/images/united_logo.png"),
                        SizedBox(
                          width: MediaQuery.sizeOf(context).width * 0.01,
                        ),
                        const ProText(
                          text: "You may want to choose",
                          clrtxt: Color(0xff000000),
                          fontWeight: FontWeight.w400,
                          fontsize: 12,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.44,
                    ),
                    BlocBuilder<ProfilecubitCubit, ProfilecubitState>(
                      builder: (context, state) {
                        return InkWell(
                          onTap: () {
                            context.read<ProfilecubitCubit>().check();
                            context
                                .read<ProfilecubitCubit>()
                                .userProfilevi(countryc.text, context);
                            // Navigator.push(
                            //   context,
                            //   MaterialPageRoute(
                            //     builder: (_) => const ProFileScreen4(),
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
