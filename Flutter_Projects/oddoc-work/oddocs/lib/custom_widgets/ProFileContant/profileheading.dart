import 'package:flutter/material.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';

class ProHeadings extends StatelessWidget {
  const ProHeadings({
    super.key,
    this.text,
  });

  final String? text;
  // final double? fontsize;
  // final String? fontfamily;
  // final FontWeight? fontWeight;
  // final Color? clr;

  @override
  Widget build(BuildContext context) {
    return OdDocText(
      text: "$text",
      fontsize: 20,
      fontfamily: "Poppins",
      fontweight: FontWeight.w500,
      clrtxt: const Color(0xff2B2B2B),
    );
  }
}
