// ignore_for_file: avoid_unnecessary_containers

import 'package:flutter/material.dart';
import 'package:oddoc/custom_widgets/ProFileContant/probutton.dart';
import 'package:oddoc/custom_widgets/ProFileContant/profileheading.dart';
import 'package:oddoc/custom_widgets/ProFileContant/protext.dart';
import 'package:oddoc/custom_widgets/arrowbtn.dart';
import 'package:oddoc/screens/DocVarification/docvarificationiii.dart';
import 'package:oddoc/screens/DocVarification/linearprogressindcatordocvalidation.dart';

class ProFileScreen7 extends StatefulWidget {
  const ProFileScreen7({super.key});

  @override
  State<ProFileScreen7> createState() => _ProFileScreen7State();
}

class _ProFileScreen7State extends State<ProFileScreen7> {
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
              LinearProgressindicatorForDocValidation(currentpage: 2),
              // LinearProgressIndicator(
              //   value: 0.7,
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
                    const ProText(
                      text:
                          "Take pictures of both sides of your government issued ID Card.",
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.03,
                    ),
                    Container(
                      child: Image.asset("Assets/images/SecurityPass.png"),
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.03,
                    ),
                    Column(
                      children: [
                        Row(
                          // mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              child: const Icon(
                                Icons.circle,
                                size: 10,
                              ),
                            ),
                            SizedBox(
                              width: MediaQuery.sizeOf(context).width * 0.03,
                            ),
                            const ProText(
                              text:
                                  "Upload a complete image of your ID\ndocument.",
                              fontWeight: FontWeight.w400,
                              fontsize: 13,
                              clrtxt: Color(0xff000000),
                            )
                          ],
                        ),
                        SizedBox(
                          height: MediaQuery.sizeOf(context).height * 0.01,
                        ),
                        Row(
                          children: [
                            Container(
                              child: const Icon(
                                Icons.circle,
                                size: 10,
                              ),
                            ),
                            SizedBox(
                              width: MediaQuery.sizeOf(context).width * 0.03,
                            ),
                            const ProText(
                              text:
                                  "Ensure all details are readable in the image\nyou upload.",
                              fontWeight: FontWeight.w400,
                              fontsize: 13,
                              clrtxt: Color(0xff000000),
                            )
                          ],
                        ),
                        SizedBox(
                          height: MediaQuery.sizeOf(context).height * 0.01,
                        ),
                        Row(
                          children: [
                            Container(
                              child: const Icon(
                                Icons.circle,
                                size: 10,
                              ),
                            ),
                            SizedBox(
                              width: MediaQuery.sizeOf(context).width * 0.03,
                            ),
                            const ProText(
                              text:
                                  "Ensure the document is original and has not\nexpired.",
                              fontWeight: FontWeight.w400,
                              fontsize: 13,
                              clrtxt: Color(0xff000000),
                            )
                          ],
                        ),
                        SizedBox(
                          height: MediaQuery.sizeOf(context).height * 0.01,
                        ),
                        Row(
                          children: [
                            Container(
                              child: const Icon(
                                Icons.circle,
                                size: 10,
                              ),
                            ),
                            SizedBox(
                              width: MediaQuery.sizeOf(context).width * 0.03,
                            ),
                            const ProText(
                              text:
                                  "Place the documents against a solid colored\nbackground.",
                              fontWeight: FontWeight.w400,
                              fontsize: 13,
                              clrtxt: Color(0xff000000),
                            )
                          ],
                        ),
                      ],
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.179,
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const ProFileScreen8()));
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
