import 'package:flutter/material.dart';

class CustomContainer extends StatelessWidget {
  const CustomContainer({
    super.key,
    this.height,
    this.width,
    this.boxclr,
    this.widget,
    this.border,
    this.borderclr,
    this.borderRadius,
  });

  final double? height;
  final double? width;
  final Color? boxclr;
  final Widget? widget;
  final Color? borderclr;
  final Border? border;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height * (height ?? 0.5),
      width: MediaQuery.sizeOf(context).width * (width ?? 0.5),
      decoration: BoxDecoration(
        color: boxclr,
        borderRadius: borderRadius,
        border: border,
      ),
      child: widget,
    );
  }
}
