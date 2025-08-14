import 'package:flutter/material.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/screens/adminpannel/adminhomework/adminsclclassviewsubhw.dart';
import 'package:theknowledge/screens/adminpannel/adminhomework/adminseldateassignehw.dart';

class AdminStudentHomeWork extends StatelessWidget {
  const AdminStudentHomeWork({super.key});

  @override
  Widget build(BuildContext context) {
    var mHeight = MediaQuery.sizeOf(context).height * 1;
    var mWidht = MediaQuery.sizeOf(context).width * 1;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Student HomeWork'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 10, right: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AdminAddStdHomeWorkDate(),
                    ),
                  );
                },
                child: Card(
                  elevation: 8,
                  child: Container(
                    height: mHeight * 0.4,
                    width: mWidht * 0.5,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 162, 192, 163),
                      borderRadius: BorderRadius.circular(
                        10,
                      ),
                    ),
                    child: Center(
                      child: customText(
                          context: context,
                          text: 'Assigne HomeWork',
                          fontSize: 40,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
            ),
            const Spacer(),
            Center(
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const AdminSelectClassViewSubjectHomeWork(),
                    ),
                  );
                  // ApiRepository().adminViewAllAssigneHomeWorkListFn();
                  // Navigator.push(
                  //   context,
                  //   MaterialPageRoute(
                  //     builder: (_) => const AdminViewAttendanceSelDate(),
                  //   ),
                  // );
                },
                child: Card(
                  elevation: 8,
                  child: Container(
                    height: mHeight * 0.4,
                    width: mWidht * 0.5,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 80, 161, 82),
                      borderRadius: BorderRadius.circular(
                        10,
                      ),
                    ),
                    child: Center(
                      child: customText(
                          context: context,
                          text: 'View HomeWork',
                          fontSize: 40,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: mHeight * 0.015,
            ),
          ],
        ),
      ),
    );
  }
}
