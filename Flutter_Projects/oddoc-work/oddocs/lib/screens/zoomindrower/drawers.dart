import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:oddoc/screens/DashBoard/dashboardnavbar.dart';
import 'package:oddoc/screens/zoomindrower/menuscreen.dart';

class CustomDrower extends StatefulWidget {
  const CustomDrower({super.key});

  @override
  State<CustomDrower> createState() => _CustomDrowerState();
}

class _CustomDrowerState extends State<CustomDrower> {
  final drawerController = ZoomDrawerController();
  @override
  Widget build(BuildContext context) {
    return ZoomDrawer(
      mainScreen: const DashBottomNavBar(),
      menuScreen: const MenuScreens(),
      borderRadius: 24,
      angle: 0.0,
      menuBackgroundColor: const Color.fromARGB(255, 93, 178, 235),
      slideWidth: MediaQuery.of(context).size.width * 0.8,
      openCurve: Curves.fastOutSlowIn,
      closeCurve: Curves.bounceOut,
    );
  }
}
