import 'package:flutter/material.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';

class ProText extends StatelessWidget {
  const ProText(
      {super.key, this.text, this.fontsize, this.fontWeight, this.clrtxt});

  final String? text;
  final double? fontsize;
  final FontWeight? fontWeight;
  final Color? clrtxt;

  @override
  Widget build(BuildContext context) {
    return OdDocText(
      text: "$text",
      fontsize: 11,
      fontfamily: "Poppins",
      fontweight: FontWeight.w400,
      clrtxt: const Color(0xff4D4D4D),
    );
  }
}
