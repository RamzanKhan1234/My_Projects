import 'dart:async';
import 'package:flutter/material.dart';
import 'package:oddoc/custom_widgets/Constant/constant.dart';
import 'package:oddoc/custom_widgets/oddoc_text_worksans.dart';
import 'package:oddoc/pageview.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const Pageviews(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        height: MediaQuery.sizeOf(context).height,
        width: MediaQuery.sizeOf(context).width,
        child: Column(
          children: [
            Constants().heightboxconstant(context, 0.37),
            const OddocTextWorkSan(
              text: "OdDoc",
              clrtxt: Color(0xFF24B0FF),
              fontfamily: 'Work Sans',
              fontsize: 48,
              fontweight: FontWeight.w600,
            ),
            Constants().heightboxconstant(context, 0.07),
            Image.asset("Assets/images/splashscreen/Loading.png"),
          ],
        ),
      ),
    );
  }
}
