import 'package:flutter/material.dart';
import 'package:theknowledge/customwidget/adminbtn.dart';
import 'package:theknowledge/screens/adminpannel/adminstd/adminaddstddet.dart';

class SuccessfullyAddStudent extends StatelessWidget {
  final String? name;
  final String? userid;
  const SuccessfullyAddStudent({super.key, this.name, this.userid});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Student Successfully'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 10, right: 10),
        child: Column(
          children: [
            const SizedBox(
              height: 60,
            ),
            Center(
              child: Container(
                height: 400,
                width: 400,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color.fromARGB(255, 210, 202, 179),
                ),
                child: const Icon(
                  Icons.done,
                  size: 100,
                  color: Colors.white,
                ),
                // child: Container(
                //   height: 100,
                //   width: 100,
                //   decoration: BoxDecoration(
                //     shape: BoxShape.circle,
                //     color: const Color.fromARGB(255, 105, 76, 160),
                //   ),
                // ),
              ),
            ),
            const SizedBox(
              height: 60,
            ),
            // BlocListener<AuthCubit, ApiState>(
            //   listener: (context, state) {
            //     // TODO: implement listener
            //     if (state.adminViewAllStd != null &&
            //         state.navigationFlags['adminviewalldet'] == true) {
            //       Navigator.pop(
            //         context,
            //         MaterialPageRoute(
            //           builder: (_) => AdminAddStudnetDet(),
            //         ),
            //       );
            //       context
            //           .read<AuthCubit>()
            //           .clearNavigationFlag('adminviewalldet');
            //     }
            //   },
            //   child: BlocBuilder<AuthCubit, ApiState>(
            //     builder: (context, state) {
            //       if (state.isLoadingAdminViewAllStd) {
            //         return adminbtn(
            //             context: context,
            //             btnwidth: 1,
            //             widget: const CircularProgressIndicator());
            //       }
            //       return InkWell(
            //         onTap: () {
            //           context
            //               .read<AuthCubit>()
            //               .adminViewAllUserscubit('student');
            //         },
            //         child:
            InkWell(
              onTap: () {
                print(userid);
                print(name);
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AdminAddStudnetDet(
                      userid: userid,
                      userName: name,
                    ),
                  ),
                );
              },
              child: adminbtn(
                context: context,
                btnwidth: 1,
                text: "Go Next Step",
              ),
            ),
            //       );
            //     },
            //   ),
            // )
          ],
        ),
      ),
    );
  }
}
