// import 'package:flutter/material.dart';
// import 'package:oddoc/custom_widgets/container.dart';

// class TestWidget extends StatelessWidget {
//   const TestWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: CustomContainer(
//         height: 0.2,
//         width: 0.2,
//         boxclr: Colors.amber,
//       ),
//     );
//   }

// import 'package:flutter/material.dart';

// class Testers extends StatefulWidget {
//   const Testers({super.key});

//   @override
//   State<Testers> createState() => _TestersState();
// }

// class _TestersState extends State<Testers> {
//   Color btnclr = Colors.white;

//   void changeclr() {
//     setState(() {
//       btnclr = Colors.blue;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: InkWell(
//           onTap: changeclr,
//           child: Container(
//             color: btnclr,
//             height: 75,
//             width: 300,
//             child: const Center(
//               child: Text(
//                 "hello",
//                 style: TextStyle(
//                   color: Colors.black,
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:date_picker_timeline/date_picker_timeline.dart';

class HorizontalDateAndTime extends StatefulWidget {
  const HorizontalDateAndTime({super.key});

  @override
  State<HorizontalDateAndTime> createState() => _HorizontalDateAndTimeState();
}

class _HorizontalDateAndTimeState extends State<HorizontalDateAndTime> {
  String? dateselects;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          DatePicker(
            DateTime.now(),
            initialSelectedDate: DateTime.now(),
            selectionColor: Colors.black,
            selectedTextColor: Colors.white,
            onDateChange: (date) {
              // New date selected
              setState(() {
                dateselects = date.toString();
                print(dateselects);
              });
            },
          ),
        ],
      ),
    );
  }
}
