import 'package:flutter/material.dart';

class Constants {
  heightboxconstant(BuildContext context, double height) {
    return SizedBox(
      height: MediaQuery.sizeOf(context).height * height,
    );
  }

  widthboxconstant(BuildContext context, double width) {
    return SizedBox(
      width: MediaQuery.sizeOf(context).width * width,
    );
  }
}
