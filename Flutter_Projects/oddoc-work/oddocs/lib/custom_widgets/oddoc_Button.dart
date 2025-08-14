// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';

class DoDocButton extends StatelessWidget {
  const DoDocButton({
    super.key,
    this.text,
    this.clr,
    this.radious,
    this.height1,
    this.width,
    this.clrtxt,
    this.fontWeighttext,
    this.fontfamilytxt,
    this.fontsizetext,
    this.border,
  });

  final String? text;
  final Color? clr;
  final double? radious;
  final double? height1;
  final double? width;
  final Color? clrtxt;
  final double? fontsizetext;
  final FontWeight? fontWeighttext;
  final String? fontfamilytxt;
  final Border? border;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height * (height1 ?? 0.051),
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(
          radious ?? 5,
        ),
        border: border,
        color: clr,
      ),
      child: Center(
        child: OdDocText(
          clrtxt: clrtxt,
          fontsize: fontsizetext,
          fontweight: fontWeighttext,
          fontfamily: "pint",
          text: "$text",
        ),
      ),
    );
  }
}
