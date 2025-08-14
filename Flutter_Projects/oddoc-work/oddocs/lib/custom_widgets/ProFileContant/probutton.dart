import 'package:flutter/material.dart';
import 'package:oddoc/custom_widgets/oddoc_Button.dart';

class ProButton extends StatelessWidget {
  const ProButton({
    super.key,
    this.text,
    this.clr,
    this.clrtext,
    this.border,
  });

  final String? text;
  final Color? clr;
  final Color? clrtext;
  final Border? border;

  @override
  Widget build(BuildContext context) {
    return DoDocButton(
      height1: 0.051,
      width: double.infinity,
      text: "$text",
      radious: 5,
      clr: clr,
      clrtxt: clrtext,
      fontWeighttext: FontWeight.w500,
      fontsizetext: 15,
      fontfamilytxt: "Poppins",
      border: border,
    );
  }
}
