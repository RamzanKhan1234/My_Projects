import 'package:flutter/material.dart';

class CircileBtn extends StatelessWidget {
  const CircileBtn({super.key, this.onpress});

  final VoidCallback? onpress;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.01,
        ),
        Padding(
          padding: const EdgeInsets.only(left: 15),
          child: Align(
            alignment: Alignment.topLeft,
            child: InkWell(
              onTap: onpress,
              child: Container(
                height: 50,
                width: 50,
                decoration: BoxDecoration(
                  color: const Color(0xffEBF7FF),
                  borderRadius: BorderRadius.circular(
                    350,
                  ),
                ),
                child: const Center(
                  child: Icon(
                    Icons.arrow_back,
                  ),
                ),
              ),
            ),
          ),
        ),
        SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.01,
        )
      ],
    );
  }
}
