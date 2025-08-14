import 'package:flutter/material.dart';
import 'package:oddoc/custom_widgets/Constant/constant.dart';
import 'package:oddoc/custom_widgets/ProFileContant/probutton.dart';
import 'package:oddoc/custom_widgets/arrowbtn.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';
import 'package:oddoc/screens/CardSelectionScreen/cardselectionscreen1.dart';
import 'package:oddoc/screens/DocVarification/linearprogressindcatordocvalidation.dart';

class ProFileScreen10 extends StatefulWidget {
  const ProFileScreen10({super.key});

  @override
  State<ProFileScreen10> createState() => _ProFileScreen10State();
}

class _ProFileScreen10State extends State<ProFileScreen10> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              CircileBtn(onpress: () {
                Navigator.pop(context);
                // Navigator.popUntil(
                //     context, (route) => route.settings.name == '/second');
              }),
              LinearProgressindicatorForDocValidation(currentpage: 4),
              // LinearProgressIndicator(
              //   value: 1,
              //   minHeight: MediaQuery.sizeOf(context).height * 0.008,
              //   color: const Color(0xff24B0FF),
              //   // valueColor: Colors.deepPurple,
              // ),
              Padding(
                padding: const EdgeInsets.only(left: 15, right: 15),
                child: Column(
                  children: [
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.05,
                    ),
                    Image.asset("Assets/images/Tick Icon.png"),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.05,
                    ),
                    const OdDocText(
                      text: "Congratulations!",
                      fontweight: FontWeight.w400,
                      fontsize: 34,
                      clrtxt: Color(0xff2B2B2B),
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.01,
                    ),
                    const OdDocText(
                      text: "Your account has been successfully created",
                      fontweight: FontWeight.w400,
                      fontsize: 14,
                      clrtxt: Color(0xff2B2B2B),
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.05,
                    ),
                    Column(
                      children: [
                        Row(
                          children: [
                            Image.asset("Assets/images/tick.png"),
                            Constants().widthboxconstant(context, 0.011),
                            const OdDocText(
                              text: "Your profile has been created",
                              clrtxt: Color(0xff3F3F3F),
                              fontfamily: 'Poppins',
                              fontsize: 12,
                              fontweight: FontWeight.w400,
                            ),
                          ],
                        ),
                        Constants().heightboxconstant(context, 0.02),
                        Row(
                          children: [
                            Image.asset("Assets/images/tick.png"),
                            Constants().widthboxconstant(context, 0.011),
                            const OdDocText(
                              text: "Your sponser has been verified",
                              clrtxt: Color(0xff3F3F3F),
                              fontfamily: 'Poppins',
                              fontsize: 12,
                              fontweight: FontWeight.w400,
                            ),
                          ],
                        ),
                        Constants().heightboxconstant(context, 0.02),
                        Row(
                          children: [
                            Image.asset("Assets/images/tick.png"),
                            Constants().widthboxconstant(context, 0.011),
                            const OdDocText(
                              text:
                                  "Your document verification request has been sent",
                              clrtxt: Color(0xff3F3F3F),
                              fontfamily: 'Poppins',
                              fontsize: 12,
                              fontweight: FontWeight.w400,
                            ),
                          ],
                        ),
                        Constants().heightboxconstant(context, 0.02),
                        Row(
                          children: [
                            Image.asset("Assets/images/tick.png"),
                            Constants().widthboxconstant(context, 0.011),
                            const OdDocText(
                              text:
                                  "Your wallet id has been created (danish.gulsher1)",
                              clrtxt: Color(0xff3F3F3F),
                              fontfamily: 'Poppins',
                              fontsize: 12,
                              fontweight: FontWeight.w400,
                            ),
                          ],
                        ),
                        Constants().heightboxconstant(context, 0.05),
                      ],
                    ),
                    SizedBox(
                      height: MediaQuery.sizeOf(context).height * 0.05,
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const CardSelectionScreen1(),
                          ),
                        );
                      },
                      child: const ProButton(
                        text: "Continue",
                        clr: Color(0xff24B0FF),
                        clrtext: Color(0xffFFFFFF),
                      ),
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
