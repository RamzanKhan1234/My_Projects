import 'package:flutter/material.dart';

class OnboardII extends StatelessWidget {
  const OnboardII({super.key});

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
                    image: AssetImage("assets/images/onboard/onboardii.png"),
                    fit: BoxFit.fill),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
