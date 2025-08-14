import 'package:flutter/material.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/screens/adminpannel/adminsubscr/adminentersubscr.dart';
import 'package:theknowledge/screens/adminpannel/adminsubscr/adminviewsubjectscr.dart';

class AdminAddSubjectScr extends StatelessWidget {
  const AdminAddSubjectScr({super.key});

  @override
  Widget build(BuildContext context) {
    var mHeight = MediaQuery.sizeOf(context).height * 1;
    var mWidth = MediaQuery.sizeOf(context).width * 1;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Subjects'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: InkWell(
              onTap: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => AdminEnterSubjectScr()));
              },
              child: Card(
                elevation: 15,
                child: Container(
                  height: mHeight * 0.4,
                  width: mWidth * 0.5,
                  decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 147, 152, 141),
                      borderRadius: BorderRadius.circular(10)),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.add,
                          size: 45,
                        ),
                        customText(
                          context: context,
                          text: 'Add Subject',
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            height: mHeight * 0.02,
          ),
          Center(
            child: InkWell(
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const AdminViewSubjectScreen()));
              },
              child: Card(
                elevation: 15,
                child: Container(
                  height: mHeight * 0.4,
                  width: mWidth * 0.5,
                  decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 134, 156, 112),
                      borderRadius: BorderRadius.circular(10)),
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.list,
                          size: 45,
                        ),
                        customText(
                          context: context,
                          text: 'View Subjects',
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
