import 'package:flutter/material.dart';
import 'package:oddoc/screens/Chats/chatthreads.dart';
import 'package:oddoc/screens/DashBoard/dashboard.dart';
import 'package:oddoc/screens/dashboradprofile/profiledashboard.dart';
import 'package:oddoc/screens/socialscreen/sociali.dart';

class DashBottomNavBar extends StatefulWidget {
  const DashBottomNavBar({super.key});

  @override
  State<DashBottomNavBar> createState() => _DashBottomNavBarState();
}

class _DashBottomNavBarState extends State<DashBottomNavBar> {
  final List<Widget> _pages = [
    const DashBoardZero(),
    const SocialI(),
    const ChatThreadsPage(),
    const DashBoardProfile()
  ];

  int _currentIndex = 0;

  void _onTap(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.blue,
        currentIndex: _currentIndex,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.grey[200],
        onTap: _onTap,
        items: [
          BottomNavigationBarItem(
              icon: Image.asset('Assets/images/dashnavbar/dashboardnavbar.png'),
              label: 'Dashboard'),
          BottomNavigationBarItem(
              icon:
                  Image.asset('Assets/images/dashnavbar/dasgnavbarprofile.png'),
              label: 'Social'),
          BottomNavigationBarItem(
              icon: Image.asset('Assets/images/chat 1.png'), label: 'chats'),
          BottomNavigationBarItem(
              icon: Image.asset('Assets/images/dashnavbar/dashnavbaracc.png'),
              label: 'Profile'),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        shape: const CircleBorder(),
        child: Image.asset('Assets/images/dashnavbar/dashnavbarphar.png'),
        onPressed: () {}, // Handle FAB tap here
      ),
    );
  }
}
