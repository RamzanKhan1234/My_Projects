import 'package:flutter/material.dart';

class CheckedImages extends StatelessWidget {
  const CheckedImages({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('data'),
      ),
      body: Column(
        children: [Image.asset('assets/images/login/logini.png')],
      ),
    );
  }
}
