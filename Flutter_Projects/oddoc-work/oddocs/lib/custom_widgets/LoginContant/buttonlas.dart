import 'package:flutter/material.dart';
import 'package:oddoc/custom_widgets/oddoc_text_poppins.dart';

class ButtonLAS extends StatelessWidget {
  const ButtonLAS({super.key, this.text});

  final String? text;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height * 0.051,
      width: double.infinity,
      color: const Color(0xff24B0FF),
      // ignore: prefer_const_constructors
      child: Center(
        child: OdDocText(
          text: "$text",
          clrtxt: const Color(0xffFFFFFF),
          fontsize: 15,
          fontweight: FontWeight.w500,
          fontfamily: "Poppins",
        ),
      ),
    );
  }
}
