import 'package:flutter/material.dart';
import 'package:oddoc/custom_widgets/oddoctextformfeild.dart';

// ignore: non_constant_identifier_names
Widget ProTextFormFeild({
  String? text,
  Icon? icon,
  Widget? myprefix,
  TextEditingController? controller,
  bool? readonly,
}) {
  return OdDocTextFormFeild(
    readonly: readonly ?? false,
    controller: controller,
    text: text,
    icon: icon,
    myprefix: myprefix,
  );
}
