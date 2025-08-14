import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class OdDocText extends StatelessWidget {
  const OdDocText({
    super.key,
    this.text,
    this.clrtxt,
    this.fontsize,
    this.fontfamily,
    this.fontweight,
    this.textAlign,
  });

  final String? text;
  final String? fontfamily;
  final Color? clrtxt;
  final double? fontsize;
  final FontWeight? fontweight;
  final TextAlign? textAlign;

  @override
  Widget build(BuildContext context) {
    return Text(
      "$text",
      overflow: TextOverflow.ellipsis,
      style: GoogleFonts.poppins(
        color: clrtxt,
        fontSize: ScreenUtil().setSp(fontsize ?? 14),
        fontWeight: fontweight,
        // Other style properties...
      ),
      textAlign: textAlign,
    );
  }
}
