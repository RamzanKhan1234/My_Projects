import 'package:flutter/material.dart';

Widget customTextFormFeild({
  required BuildContext context,
  String? labletext,
  TextEditingController? controller,
}) {
  return TextFormField(
    controller: controller,
    decoration: InputDecoration(
      labelText: "$labletext",
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
      ),
    ),
  );
}
