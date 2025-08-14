import "package:flutter/material.dart";
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';

class ProTextFeildHeading extends StatelessWidget {
  const ProTextFeildHeading({super.key, this.text});

  final String? text;

  @override
  Widget build(BuildContext context) {
    return OdDocText(
      text: "$text",
      fontsize: 15,
      fontfamily: "Poppins",
      fontweight: FontWeight.w400,
      clrtxt: const Color(0xff333333),
    );
  }
}
