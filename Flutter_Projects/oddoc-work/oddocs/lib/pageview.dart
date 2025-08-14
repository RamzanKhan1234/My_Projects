// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:oddoc/screens/CardSelectionScreen/bottomsheet.dart';
import 'package:oddoc/screens/CardSelectionScreen/bottomsheetii.dart';
import 'package:oddoc/screens/CardSelectionScreen/bottomsheetiii.dart';
import 'package:oddoc/screens/CardSelectionScreen/bottomsheetiv.dart';
import 'package:oddoc/screens/CardSelectionScreen/cardselectionscreen1.dart';
import 'package:oddoc/screens/CardSelectionScreen/cardselectionscreen2.dart';
import 'package:oddoc/screens/CardSelectionScreen/cardselectionscreen3.dart';
import 'package:oddoc/screens/DashBoard/aboutus.dart';
import 'package:oddoc/screens/DashBoard/appsetting.dart';
import 'package:oddoc/screens/DashBoard/dashboard.dart';
import 'package:oddoc/screens/DashBoard/dashboard1.dart';
import 'package:oddoc/screens/DashBoard/dashboardnavbar.dart';
import 'package:oddoc/screens/HomeScreen/bottomnavbar.dart';
import 'package:oddoc/screens/HomeScreen/homescreen.dart';
import 'package:oddoc/screens/HomeScreen/homescreen2.dart';
import 'package:oddoc/screens/HomeScreen/homescreen3.dart';
import 'package:oddoc/screens/HomeScreen/homescreeniv.dart';
import 'package:oddoc/screens/Login&SignUpScreens/loginscreenv2.dart';
import 'package:oddoc/screens/Login&SignUpScreens/signupscreen1.dart';
import 'package:oddoc/screens/Login&SignUpScreens/signupscreen2.dart';
import 'package:oddoc/screens/OnBoardScreens/onboard_screen_2.dart';
import 'package:oddoc/screens/OnBoardScreens/onboard_screen_3.dart';
import 'package:oddoc/screens/OnBoardScreens/onboard_screen_4.dart';
import 'package:oddoc/screens/Sponserd/profilescreen1.dart';
import 'package:oddoc/screens/DocVarification/profilescreen10.dart';
import 'package:oddoc/screens/Sponserd/profilescreen1point1.dart';
import 'package:oddoc/screens/Sponserd/profilescreen1point2.dart';
import 'package:oddoc/screens/Sponserd/profilescreen1point3.dart';
import 'package:oddoc/screens/Profilecreation/profilecreationi.dart';
import 'package:oddoc/screens/Profilecreation/profilecreationii.dart';
import 'package:oddoc/screens/Profilecreation/profilecreationiii.dart';
import 'package:oddoc/screens/Profilecreation/profilecreationiv.dart';
import 'package:oddoc/screens/Profilecreation/profilecreationv.dart';
import 'package:oddoc/screens/DocVarification/docvarificationi.dart';
import 'package:oddoc/screens/DocVarification/docvarificationii.dart';
import 'package:oddoc/screens/DocVarification/docvarificationiii.dart';
import 'package:oddoc/screens/DashBoard/myearning.dart';
import 'package:oddoc/screens/DashBoard/myearningii.dart';
import 'package:oddoc/screens/DashBoard/myearningiii.dart';
import 'package:oddoc/screens/splash.dart';
import 'package:oddoc/screens/zoomindrower/drawers.dart';

class Pageviews extends StatefulWidget {
  const Pageviews({super.key});

  @override
  State<Pageviews> createState() => _PageviewsState();
}

class _PageviewsState extends State<Pageviews> {
  @override
  Widget build(BuildContext context) {
    final PageController contrl = PageController(initialPage: 0);
    // int counts = 0;

    return Scaffold(
      body: PageView(
        controller: contrl,
        onPageChanged: (index) {},
        // physics: const NeverScrollableScrollPhysics(),
        children: const [
          // SplashScreen(),
          OnBoardScreen2(),
          OnBoardScreen3(),
          OnBoardScreen4(),
          LoginScreenV2(),
          SignUpScreen1(),
          SignUpScreen2(),
          ProFileScreen1(),
          ProfileScreen1Pont1(),
          // ProfileScreen1Point2(),
          // ProfileScreen1Point2(),
          ProflieScreen1Point3(),
          ProfileScreen2(),
          ProFileScreen3(),
          ProFileScreen4(),
          ProFileScreen5(),
          // ProfileScreen5point1(),
          ProFileScreen6(),
          ProFileScreen7(),
          ProFileScreen8(),
          // ProfileScreen8point1(),
          ProFileScreen8(),
          ProFileScreen10(),
          CardSelectionScreen1(),
          CardSelectionScreen2(),
          CardSelectionScreen3(),
          CustomBottomSheets(),
          CustomBottomSheetsII(),
          CustomBottomSheetsIII(),
          CustomBottomSheetIV(),
          // DashBoardZero(),
          CustomDrower(),
          CustomBottomSheets(),
          // MyEarnings(),
          // MyEarningII(),
          // MyEarningIII(),
          // Imagepickers(),
          // HomeScreen(),
          // HomeScreen2(),
          // HomeScreen3(),
          // HomeScreenii(),
          // DashBoardZero(),
          // DashBoard(),
          // AppSettingMain(),
          // AboutUs(),
          // MyEarnings(),
          // MyEarningII(),
          // MyEarningIII(),
        ],
      ),
    );
  }
}
