import 'package:flutter/material.dart';
import 'package:oddoc/custom_widgets/Constant/constant.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';
import 'package:oddoc/screens/dashboradprofile/profilecustomfunction.dart';

class DashBoardProfile extends StatelessWidget {
  const DashBoardProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Constants().widthboxconstant(context, 0.01),
          // Container(
          //   height: MediaQuery.sizeOf(context).height * 0.08,
          //   width: MediaQuery.sizeOf(context).width * 0.08,
          //   decoration: BoxDecoration(
          //     shape: BoxShape.circle,
          //     border: Border.all(
          //       width: 1,
          //       color: Colors.white,
          //     ),
          //   ),
          //   child: const Center(
          //     child: Icon(
          //       Icons.arrow_back,
          //       color: Colors.white,
          //       size: 25,
          //     ),
          //   ),
          // ),
          const Spacer(),
          const OdDocText(
            text: "Profile",
            fontweight: FontWeight.w500,
            fontsize: 16,
            clrtxt: Color(0xffFFFFFF),
          ),
          const Spacer(),
          Container(),
          Constants().widthboxconstant(context, 0.01)
        ],
        centerTitle: true,
        backgroundColor: const Color(0xff1E76F9),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Column(
              // crossAxisAlignment: CrossAxisAlignment.center,
              // mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(
                  child: Image.asset(
                      "Assets/images/dashboardprofile/dashboardproi.png"),
                ),
                const OdDocText(
                  text: "Andy Adam",
                  fontfamily: "Poppion",
                  fontsize: 20,
                  fontweight: FontWeight.w500,
                  clrtxt: Color(0xff333333),
                )
              ],
            ),
            Constants().heightboxconstant(context, 0.04),
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15),
              child: Column(
                children: [
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.start,
                  //   crossAxisAlignment: CrossAxisAlignment.center,
                  //   children: [
                  //     Image.asset(
                  //       "Assets/images/dashboardprofile/dashboardproii.png",
                  //     ),
                  //     Constants().widthboxconstant(context, 0.03),
                  //     OdDocText(
                  //       text: "Personal Information",
                  //       fontfamily: "Poppion",
                  //       fontsize: 18,
                  //       fontweight: FontWeight.w400,
                  //       clrtxt: Color(0xff333333),
                  //     ),
                  //     Spacer(),
                  //     Image.asset(
                  //       "Assets/images/dashboardprofile/dashboardproviii.png",
                  //     ),
                  //   ],
                  // ),
                  Constants().heightboxconstant(context, 0.01),
                  // Container(
                  //   height: 1,
                  //   color: Color(0xffD0D0D0),
                  // ),
                  Constants().heightboxconstant(context, 0.02),
                  dashBoardProfilei(
                    context: context,
                    firstimgpath:
                        "Assets/images/dashboardprofile/dashboardproii.png",
                    txt: "Personal Information",
                    secondimgpath:
                        "Assets/images/dashboardprofile/dashboardproviii.png",
                  ),
                  Constants().heightboxconstant(context, 0.01),
                  Container(
                    height: 1,
                    color: const Color(0xffD0D0D0),
                  ),
                  Constants().heightboxconstant(context, 0.02),
                  dashBoardProfilei(
                    context: context,
                    firstimgpath:
                        "Assets/images/dashboardprofile/dashboardproiii.png",
                    txt: "Payment Methods",
                    secondimgpath:
                        "Assets/images/dashboardprofile/dashboardproviii.png",
                  ),
                  Constants().heightboxconstant(context, 0.01),
                  Container(
                    height: 1,
                    color: const Color(0xffD0D0D0),
                  ),
                  Constants().heightboxconstant(context, 0.02),
                  dashBoardProfilei(
                    context: context,
                    firstimgpath:
                        "Assets/images/dashboardprofile/dashboardproiv.png",
                    txt: "Settings",
                    secondimgpath:
                        "Assets/images/dashboardprofile/dashboardproviii.png",
                  ),
                  Constants().heightboxconstant(context, 0.01),
                  Container(
                    height: 1,
                    color: const Color(0xffD0D0D0),
                  ),
                  Constants().heightboxconstant(context, 0.02),
                  dashBoardProfilei(
                    context: context,
                    firstimgpath:
                        "Assets/images/dashboardprofile/dashboardprov.png",
                    txt: "Help Center",
                    secondimgpath:
                        "Assets/images/dashboardprofile/dashboardproviii.png",
                  ),
                  Constants().heightboxconstant(context, 0.01),
                  Container(
                    height: 1,
                    color: const Color(0xffD0D0D0),
                  ),
                  Constants().heightboxconstant(context, 0.02),
                  dashBoardProfilei(
                    context: context,
                    firstimgpath:
                        "Assets/images/dashboardprofile/dashboardprovi.png",
                    txt: "Privacy Policy",
                    secondimgpath:
                        "Assets/images/dashboardprofile/dashboardproviii.png",
                  ),
                  Constants().heightboxconstant(context, 0.01),
                  Container(
                    height: 1,
                    color: const Color(0xffD0D0D0),
                  ),
                  Constants().heightboxconstant(context, 0.02),
                  dashBoardProfilei(
                    context: context,
                    firstimgpath:
                        "Assets/images/dashboardprofile/dashboardprovii.png",
                    txt: "Logout",
                    secondimgpath:
                        "Assets/images/dashboardprofile/dashboardproviii.png",
                  ),
                  Constants().heightboxconstant(context, 0.01),
                  Container(
                    height: 1,
                    color: const Color(0xffD0D0D0),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
