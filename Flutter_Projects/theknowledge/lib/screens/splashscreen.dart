import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          textAlign: TextAlign.center,
          "The\n Knowledge\n School",
          style: TextStyle(
            fontSize: 45,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
