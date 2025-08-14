import 'package:flutter/material.dart';
import 'package:oddoc/screens/HomeScreen/homescreen.dart';
import 'package:oddoc/screens/HomeScreen/homescreen2.dart';
import 'package:oddoc/screens/HomeScreen/homescreen3.dart';

class BottonNavBar extends StatefulWidget {
  const BottonNavBar({
    super.key,
  });

  @override
  State<BottonNavBar> createState() => _BottonNavBarState();
}

class _BottonNavBarState extends State<BottonNavBar> {
  int indexval = 0;

  final List screen = [
    const HomeScreen(),
    const HomeScreen2(),
    const HomeScreen3(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screen[indexval],
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value) {
          setState(() {
            indexval = value;
          });
        },
        currentIndex: indexval,
        // ignore: prefer_const_literals_to_create_immutables
        items: [
          const BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          const BottomNavigationBarItem(
              icon: Icon(Icons.search), label: "Search"),
          const BottomNavigationBarItem(
              icon: Icon(Icons.person), label: 'profile')
        ],
      ),
    );
  }
}
