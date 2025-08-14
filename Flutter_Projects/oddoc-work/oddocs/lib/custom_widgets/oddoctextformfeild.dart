// ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';

Widget OdDocTextFormFeild({
  String? text,
  Icon? icon,
  Widget? myprefix,
  Color? bodyclr,
  TextEditingController? controller,
  bool? readonly,
  void Function(String)? onchange,
}) {
  return Container(
    decoration: BoxDecoration(
      color: bodyclr ?? const Color(0xffEBF7FF),
      borderRadius: BorderRadius.circular(5),
    ),
    child: TextFormField(
      onChanged: onchange,
      style: const TextStyle(color: Colors.black),
      readOnly: readonly ?? false,
      controller: controller,
      decoration: InputDecoration(
        border: InputBorder.none,
        labelText: "$text",
        labelStyle: const TextStyle(color: Color(0xff4E4E4E)),
        suffixIcon: icon,
        contentPadding: const EdgeInsets.only(left: 15),
        prefixIcon: myprefix,
      ),
    ),
  );
}
