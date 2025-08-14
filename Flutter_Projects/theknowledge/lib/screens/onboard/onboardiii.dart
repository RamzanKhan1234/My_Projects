import 'package:flutter/material.dart';

class OnBoardIII extends StatelessWidget {
  const OnBoardIII({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              height: MediaQuery.sizeOf(context).height * 0.5,
              width: MediaQuery.sizeOf(context).width * 1,
              decoration: const BoxDecoration(
                image: DecorationImage(
                    image: AssetImage("assets/images/onboard/onboardiii.png"),
                    fit: BoxFit.fill),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
