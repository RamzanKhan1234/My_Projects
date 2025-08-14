// ignore_for_file: must_be_immutable, avoid_print, avoid_unnecessary_containers, unused_local_variable

import 'package:country_picker/country_picker.dart';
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

class ProFileScreen5 extends StatefulWidget {
  const ProFileScreen5({
    super.key,
  });

  @override
  State<ProFileScreen5> createState() => _ProFileScreen5State();
}

class _ProFileScreen5State extends State<ProFileScreen5> {
  TextEditingController countryc = TextEditingController();
  TextEditingController cityc = TextEditingController();
  TextEditingController address1c = TextEditingController();
  TextEditingController address2c = TextEditingController();
  TextEditingController postaladdress = TextEditingController();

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
              const CustomLinearProgressIndicatorProfileCreation(
                currentPage: 4,
                totalPages: 5,
              ),
              // LinearProgressIndicator(
              //   value: 0.5,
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
                      text: "What is your current residential address?",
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
                        text: "Country / Region",
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Container(
                      decoration: BoxDecoration(
                          color: const Color(0xffEBF7FF),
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
                        style: const TextStyle(color: Colors.black),
                        controller: countryc,
                        onChanged: (value) {
                          value = countryc.toString();
                        },
                        decoration: const InputDecoration(
                          hintText: "Country / Region",
                          contentPadding:
                              EdgeInsets.only(left: 7, top: 12, bottom: 12),
                          suffixIcon: Icon(Icons.arrow_drop_down),
                          // border:  OutlineInputBorder(),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.01,
                    ),
                    const Align(
                      alignment: Alignment.bottomLeft,
                      child: ProTextFeildHeading(
                        text: "City",
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    ProTextFormFeild(
                      controller: cityc,
                      text: "Enter your city",
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.02,
                    ),
                    const Align(
                      alignment: Alignment.bottomLeft,
                      child: ProTextFeildHeading(
                        text: "Residential Address",
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    ProTextFormFeild(
                      controller: address1c,
                      text: "Address line 1",
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    ProTextFormFeild(
                      controller: address2c,
                      text: "Address line 2",
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    const Align(
                      alignment: Alignment.bottomLeft,
                      child: ProTextFeildHeading(
                        text: "Postal code",
                      ),
                    ),
                    ProTextFormFeild(
                        text: "Enter postal code", controller: postaladdress),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.062,
                    ),
                    InkWell(
                      onTap: () {
                        context.read<ProfilecubitCubit>().check();
                        context.read<ProfilecubitCubit>().userProfileviii(
                              countryc.text,
                              cityc.text,
                              address1c.text,
                              address2c.text,
                              postaladdress.text,
                              context,
                            );
                        // Navigator.push(
                        //   context,
                        //   MaterialPageRoute(
                        //     builder: (_) => const ProfileScreen5point1(),
                        //   ),
                        // );
                      },
                      child: const ProButton(
                        text: "Continue",
                        clr: Color(0xff24B0FF),
                        clrtext: Color(0xffFFFFFF),
                      ),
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
