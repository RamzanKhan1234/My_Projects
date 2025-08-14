import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/customwidget/adminbtn.dart';
import 'package:theknowledge/screens/adminpannel/adminallusers/adminviewuserdet.dart';

class AdminSuccessfullyAddStudentByallStd extends StatelessWidget {
  const AdminSuccessfullyAddStudentByallStd({super.key});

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
              height: 100,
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
              height: 100,
            ),
            BlocListener<AuthCubit, ApiState>(
              listener: (context, state) {
                // TODO: implement listener
                if (state.adminViewAllStd != null &&
                    state.navigationFlags['editstudent'] == true) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AdminViewUserDet(),
                    ),
                  );
                }
              },
              child: BlocBuilder<AuthCubit, ApiState>(
                builder: (context, state) {
                  if (state.isLoadingAdminAddStdDet) {
                    return adminbtn(
                      context: context,
                      btnwidth: 1,
                      text: "Go Next Step",
                    );
                  }
                  return InkWell(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AdminViewUserDet(),
                        ),
                      );
                      context
                          .read<AuthCubit>()
                          .clearNavigationFlag('editstudent');
                    },
                    child: adminbtn(
                      context: context,
                      btnwidth: 1,
                      text: "Go Next Step",
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
