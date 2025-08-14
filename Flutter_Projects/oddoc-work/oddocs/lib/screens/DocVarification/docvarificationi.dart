// ignore_for_file: unused_import, avoid_print

import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:oddoc/cubit/documentvarification/documentvarification_cubit.dart';
import 'package:oddoc/cubit/profile/profilecubit_cubit.dart';
import 'package:oddoc/custom_widgets/ProFileContant/probutton.dart';
import 'package:oddoc/custom_widgets/ProFileContant/profileheading.dart';
import 'package:oddoc/custom_widgets/ProFileContant/protextfeild.dart';
import 'package:oddoc/custom_widgets/ProFileContant/protxtbtn.dart';
import 'package:oddoc/custom_widgets/ProFileContant/textfeildheading.dart';
import 'package:oddoc/custom_widgets/arrowbtn.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';
import 'package:oddoc/screens/DocVarification/linearprogressindcatordocvalidation.dart';
import 'package:oddoc/screens/Profilecreation/profilecreationi.dart';
import 'package:oddoc/screens/Profilecreation/profilecreationiv.dart';
import 'package:oddoc/screens/Profilecreation/profilecreationv.dart';
import 'package:oddoc/screens/DocVarification/docvarificationii.dart';

class ProFileScreen6 extends StatefulWidget {
  const ProFileScreen6({super.key});

  @override
  State<ProFileScreen6> createState() => _ProFileScreen6State();
}

class _ProFileScreen6State extends State<ProFileScreen6> {
  TextEditingController countryc = TextEditingController();

  // TextEditingController cardtypec = TextEditingController();
  // int? selectval;

  @override
  void initState() {
    super.initState();
    context.read<DocumentvarificationCubit>().cardid("IdCard");
  }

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
              LinearProgressindicatorForDocValidation(currentpage: 1),
              // LinearProgressIndicator(
              //   value: 0.6,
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
                    const Align(
                      alignment: Alignment.bottomLeft,
                      child: ProHeadings(
                        text: "Document verification",
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    const Align(
                      alignment: Alignment.bottomLeft,
                      child: ProTextFeildHeading(
                        text: "Document Issuing Country / Region",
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
                      height: MediaQuery.sizeOf(context).height * 0.02,
                    ),
                    const Align(
                      alignment: Alignment.bottomLeft,
                      child: ProTextFeildHeading(
                        text: "Document type",
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    BlocBuilder<DocumentvarificationCubit,
                        DocumentvarificationState>(
                      builder: (context, state) {
                        if (state is DocumentIdCard) {
                          return InkWell(
                            onTap: () {
                              context
                                  .read<DocumentvarificationCubit>()
                                  .cardid("Id Card");
                            },
                            child: Container(
                              height: 50,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.green,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Padding(
                                padding:
                                    const EdgeInsets.only(left: 5, right: 5),
                                child: Row(
                                  children: [
                                    Container(
                                      height: 35,
                                      width: 35,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5),
                                        image: const DecorationImage(
                                          image: AssetImage(
                                            "Assets/images/security.png",
                                          ),
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    const OdDocText(
                                      text: "ID Card",
                                      clrtxt: Colors.black,
                                    ),
                                    const Spacer(),
                                    const Icon(Icons.done),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }

                        return InkWell(
                          onTap: () {
                            context
                                .read<DocumentvarificationCubit>()
                                .cardid("IdCard");
                          },
                          child: Container(
                            height: 50,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: const Color(0xffEBF7FF),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 5, right: 5),
                              child: Row(
                                children: [
                                  Container(
                                    height: 35,
                                    width: 35,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5),
                                      image: const DecorationImage(
                                        image: AssetImage(
                                          "Assets/images/security.png",
                                        ),
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  const OdDocText(
                                    text: "ID Card",
                                    clrtxt: Colors.black,
                                  ),
                                  const Spacer(),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    BlocBuilder<DocumentvarificationCubit,
                        DocumentvarificationState>(
                      builder: (context, state) {
                        if (state is DocumentPassport) {
                          return InkWell(
                            onTap: () {
                              context
                                  .read<DocumentvarificationCubit>()
                                  .passport("Passport");
                            },
                            child: Container(
                              height: 50,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.green,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Padding(
                                padding:
                                    const EdgeInsets.only(left: 5, right: 5),
                                child: Row(
                                  children: [
                                    Container(
                                      height: 35,
                                      width: 35,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5),
                                        image: const DecorationImage(
                                          image: AssetImage(
                                              "Assets/images/passport.png"),
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    const OdDocText(
                                      text: "Passport",
                                      clrtxt: Colors.black,
                                    ),
                                    const Spacer(),
                                    const Icon(Icons.done),
                                  ],
                                ),
                              ),
                            ),
                          );
                        } else if (state is DocumentPassportLoading) {
                          return Container(
                            height: 50,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: const Color(0xffEBF7FF),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 5, right: 5),
                              child: Row(
                                children: [
                                  Container(
                                    height: 35,
                                    width: 35,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5),
                                      image: const DecorationImage(
                                        image: AssetImage(
                                            "Assets/images/passport.png"),
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  const OdDocText(
                                    text: "Passport",
                                    clrtxt: Colors.black,
                                  ),
                                  const Spacer(),
                                ],
                              ),
                            ),
                          );
                        }
                        return InkWell(
                          onTap: () {
                            context
                                .read<DocumentvarificationCubit>()
                                .passport("passport");
                          },
                          child: Container(
                            height: 50,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: const Color(0xffEBF7FF),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 5, right: 5),
                              child: Row(
                                children: [
                                  Container(
                                    height: 35,
                                    width: 35,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5),
                                      image: const DecorationImage(
                                        image: AssetImage(
                                            "Assets/images/passport.png"),
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  const OdDocText(
                                    text: "Passport",
                                    clrtxt: Colors.black,
                                  ),
                                  const Spacer(),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    BlocBuilder<DocumentvarificationCubit,
                        DocumentvarificationState>(
                      builder: (context, state) {
                        if (state is DocumentDriving) {
                          return InkWell(
                            onTap: () {
                              context
                                  .read<DocumentvarificationCubit>()
                                  .driving("Driving");
                            },
                            child: Container(
                              height: 50,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.green,
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Padding(
                                padding:
                                    const EdgeInsets.only(left: 5, right: 5),
                                child: Row(
                                  children: [
                                    Container(
                                      height: 35,
                                      width: 35,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5),
                                        image: const DecorationImage(
                                          image: AssetImage(
                                              "Assets/images/licen.png"),
                                          fit: BoxFit.fill,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    const OdDocText(
                                      text: "Driver’s license",
                                      clrtxt: Colors.black,
                                    ),
                                    const Spacer(),
                                    const Icon(Icons.done),
                                  ],
                                ),
                              ),
                            ),
                          );
                        } else if (state is DocumentDrivingLoading) {
                          return Container(
                            height: 50,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: const Color(0xffEBF7FF),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 5, right: 5),
                              child: Row(
                                children: [
                                  Container(
                                    height: 35,
                                    width: 35,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5),
                                      image: const DecorationImage(
                                        image: AssetImage(
                                            "Assets/images/licen.png"),
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  const OdDocText(
                                    text: "Driver’s license",
                                    clrtxt: Colors.black,
                                  ),
                                  const Spacer(),
                                ],
                              ),
                            ),
                          );
                        }
                        return InkWell(
                          onTap: () {
                            context
                                .read<DocumentvarificationCubit>()
                                .driving("Driving");
                          },
                          child: Container(
                            height: 50,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: const Color(0xffEBF7FF),
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(left: 5, right: 5),
                              child: Row(
                                children: [
                                  Container(
                                    height: 35,
                                    width: 35,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5),
                                      image: const DecorationImage(
                                        image: AssetImage(
                                            "Assets/images/licen.png"),
                                        fit: BoxFit.fill,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  const OdDocText(
                                    text: "Driver’s license",
                                    clrtxt: Colors.black,
                                  ),
                                  const Spacer(),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.289,
                    ),
                    InkWell(
                      onTap: () {
                        context
                            .read<DocumentvarificationCubit>()
                            .selectcountry(countryc.text, context);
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
                    BlocBuilder<DocumentvarificationCubit,
                        DocumentvarificationState>(
                      builder: (context, state) {
                        return ProTxtBtn(
                          onpress: () {},
                          text: "skip",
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
