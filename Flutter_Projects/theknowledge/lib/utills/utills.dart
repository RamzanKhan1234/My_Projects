import 'package:flutter/material.dart';
import 'package:theknowledge/customwidget/customtext.dart';

class Utils {
  final BuildContext? context;
  Utils(this.context);

  height(BuildContext context, double heights) {
    return MediaQuery.sizeOf(context).height * heights;
  }

  width(BuildContext context, double wth) {
    return MediaQuery.sizeOf(context).width * wth;
  }

  //show message

  void showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 3)),
    );
  }

  scrollabletext(
    BuildContext context,
    double cWidth,
    String? text,
    Color? textclr, [
    double? sizeboxheight,
    Widget? widget,
    double? fontsize,
  ]) {
    var mWidth = MediaQuery.sizeOf(context).height * 1;
    return Container(
      width: mWidth * cWidth,
      // color: boxclr ?? Colors.transparent,
      decoration:
          BoxDecoration(border: Border.all(color: Colors.black, width: 1)),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            customText(
              context: context,
              text: text,
              textclr: textclr,
              fontSize: fontsize ?? 20,
              fontWeight: FontWeight.bold,
            ),
            SizedBox(
              width: mWidth * (sizeboxheight ?? 0.000001),
            ),
            widget ?? Container()
          ],
        ),
      ),
    );
  }
}
