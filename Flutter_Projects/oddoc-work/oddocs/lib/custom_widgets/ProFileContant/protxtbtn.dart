import 'package:flutter/material.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';

class ProTxtBtn extends StatelessWidget {
  const ProTxtBtn({super.key, @required this.onpress, this.text});

  final String? text;
  final VoidCallback? onpress;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onpress,
      child: OdDocText(
        text: "$text",
        fontsize: 12,
        fontweight: FontWeight.w400,
        clrtxt: const Color(0xff4D4D4D),
      ),
    );
  }
}
