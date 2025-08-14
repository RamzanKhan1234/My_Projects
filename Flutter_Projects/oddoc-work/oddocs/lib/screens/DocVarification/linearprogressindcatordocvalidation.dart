import 'package:flutter/material.dart';

// ignore: non_constant_identifier_names
Widget LinearProgressindicatorForDocValidation({required int currentpage}) {
  double progressvalue = (currentpage) / 4;
  return LinearProgressIndicator(
    backgroundColor: Colors.grey,
    valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
    value: progressvalue,
  );
}
