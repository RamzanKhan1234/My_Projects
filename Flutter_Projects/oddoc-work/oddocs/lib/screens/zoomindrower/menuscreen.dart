import 'package:flutter/material.dart';
import 'package:oddoc/custom_widgets/Constant/constant.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';
import 'package:oddoc/screens/DashBoard/aboutus.dart';
import 'package:oddoc/screens/DashBoard/appsetting.dart';
import 'package:oddoc/screens/DashBoard/myearning.dart';
import 'package:oddoc/screens/DashBoard/myearningiii.dart';
import 'package:oddoc/screens/HomeScreen/homescreen.dart';
import 'package:oddoc/screens/testgraphwidget.dart';

class MenuScreens extends StatefulWidget {
  const MenuScreens({super.key});

  @override
  State<MenuScreens> createState() => _MenuScreensState();
}

class _MenuScreensState extends State<MenuScreens> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: MediaQuery.sizeOf(context).height,
        width: MediaQuery.sizeOf(context).width,
        color: const Color.fromARGB(255, 93, 178, 235),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Constants().heightboxconstant(context, 0.02),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              // crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset("Assets/images/customdrawer/draweri.png"),
                // Constants().widthboxconstant(context, 0.01),
                const Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    OdDocText(
                      text: "Adnan Dogar",
                      fontfamily: "poppion",
                      fontsize: 15,
                      fontweight: FontWeight.w500,
                      textAlign: TextAlign.left,
                      clrtxt: Color(0xffFFFFFF),
                    ),
                    OdDocText(
                      text: "adnan@gmail.com",
                      fontfamily: "poppion",
                      fontsize: 13,
                      fontweight: FontWeight.w400,
                      textAlign: TextAlign.left,
                      clrtxt: Color(0xffFFFFFF),
                    ),
                  ],
                ),
                const Spacer(),
              ],
            ),
            Constants().heightboxconstant(context, 0.04),
            Padding(
              padding: const EdgeInsets.only(left: 15),
              child: Column(
                children: [
                  InkWell(
                    // onTap: () {
                    //   Navigator.push(context,
                    //       MaterialPageRoute(builder: (_) => ));
                    // },
                    child: Row(
                      children: [
                        Image.asset("Assets/images/customdrawer/drawerii.png"),
                        Constants().widthboxconstant(context, 0.02),
                        const OdDocText(
                          text: "Home",
                          fontfamily: "poppion",
                          fontsize: 16,
                          fontweight: FontWeight.w500,
                          textAlign: TextAlign.left,
                          clrtxt: Color(0xffFFFFFF),
                        ),
                      ],
                    ),
                  ),
                  Constants().heightboxconstant(context, 0.014),
                  Container(
                    height: 1,
                    color: Colors.white,
                  ),
                  Constants().heightboxconstant(context, 0.014),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const MyEarningIII()));
                    },
                    child: Row(
                      children: [
                        Image.asset("Assets/images/customdrawer/draweriii.png"),
                        Constants().widthboxconstant(context, 0.02),
                        const OdDocText(
                          text: "My Card",
                          fontfamily: "poppion",
                          fontsize: 16,
                          fontweight: FontWeight.w500,
                          textAlign: TextAlign.left,
                          clrtxt: Color(0xffFFFFFF),
                        ),
                      ],
                    ),
                  ),
                  Constants().heightboxconstant(context, 0.014),
                  Container(
                    height: 1,
                    color: Colors.white,
                  ),
                  Constants().heightboxconstant(context, 0.014),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const HomeScreen()));
                    },
                    child: Row(
                      children: [
                        Image.asset("Assets/images/customdrawer/draweriv.png"),
                        Constants().widthboxconstant(context, 0.02),
                        const OdDocText(
                          text: "My Appintments",
                          fontfamily: "poppion",
                          fontsize: 16,
                          fontweight: FontWeight.w500,
                          textAlign: TextAlign.left,
                          clrtxt: Color(0xffFFFFFF),
                        ),
                      ],
                    ),
                  ),
                  Constants().heightboxconstant(context, 0.014),
                  Container(
                    height: 1,
                    color: Colors.white,
                  ),
                  Constants().heightboxconstant(context, 0.014),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const MyEarnings()));
                    },
                    child: Row(
                      children: [
                        Image.asset("Assets/images/customdrawer/drawerv.png"),
                        Constants().widthboxconstant(context, 0.02),
                        const OdDocText(
                          text: "My Earnings",
                          fontfamily: "poppion",
                          fontsize: 16,
                          fontweight: FontWeight.w500,
                          textAlign: TextAlign.left,
                          clrtxt: Color(0xffFFFFFF),
                        ),
                      ],
                    ),
                  ),
                  Constants().heightboxconstant(context, 0.014),
                  Container(
                    height: 1,
                    color: Colors.white,
                  ),
                  Constants().heightboxconstant(context, 0.014),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const GraphTreeDemo()));
                    },
                    child: Row(
                      children: [
                        Image.asset("Assets/images/customdrawer/drawervi.png"),
                        Constants().widthboxconstant(context, 0.02),
                        const OdDocText(
                          text: "My Team",
                          fontfamily: "poppion",
                          fontsize: 16,
                          fontweight: FontWeight.w500,
                          textAlign: TextAlign.left,
                          clrtxt: Color(0xffFFFFFF),
                        ),
                      ],
                    ),
                  ),
                  Constants().heightboxconstant(context, 0.014),
                  Container(
                    height: 1,
                    color: Colors.white,
                  ),
                  Constants().heightboxconstant(context, 0.014),
                  InkWell(
                    onTap: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const AppSettingMain()));
                    },
                    child: Row(
                      children: [
                        Image.asset("Assets/images/customdrawer/drawervii.png"),
                        Constants().widthboxconstant(context, 0.02),
                        const OdDocText(
                          text: "Settings",
                          fontfamily: "poppion",
                          fontsize: 16,
                          fontweight: FontWeight.w500,
                          textAlign: TextAlign.left,
                          clrtxt: Color(0xffFFFFFF),
                        ),
                      ],
                    ),
                  ),
                  Constants().heightboxconstant(context, 0.014),
                  Constants().heightboxconstant(context, 0.36),
                  // Spacer(),
                  Row(
                    children: [
                      Image.asset("Assets/images/customdrawer/drawerviii.png"),
                      Constants().widthboxconstant(context, 0.02),
                      const OdDocText(
                        text: "Settings",
                        fontfamily: "poppion",
                        fontsize: 14,
                        fontweight: FontWeight.w500,
                        textAlign: TextAlign.left,
                        clrtxt: Color(0xffFFFFFF),
                      ),
                    ],
                  ),
                  Constants().heightboxconstant(context, 0.014),
                  InkWell(
                    onTap: () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (_) => const AboutUs()));
                    },
                    child: const Align(
                      alignment: Alignment.bottomLeft,
                      child: OdDocText(
                        text: "App Version 1.0.0",
                        fontfamily: "poppion",
                        fontsize: 16,
                        fontweight: FontWeight.w600,
                        textAlign: TextAlign.left,
                        clrtxt: Color(0xffFFFFFF),
                      ),
                    ),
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
