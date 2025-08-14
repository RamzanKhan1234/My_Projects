import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/customwidget/adminbtn.dart';
import 'package:theknowledge/customwidget/customtextformfeild.dart';
import 'package:theknowledge/screens/adminpannel/adminstd/adminaddstddetsf.dart';

class AdminAddStudnetDet extends StatelessWidget {
  AdminAddStudnetDet({super.key, @required this.userid, this.userName});

  final String? userid;
  final String? userName;

  final TextEditingController? rollnoC = TextEditingController();
  final TextEditingController? subjectsC = TextEditingController();
  final TextEditingController? sectionC = TextEditingController();
  final TextEditingController? classC = TextEditingController();
  final TextEditingController? cityC = TextEditingController();
  final TextEditingController? feesC = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final mheight = MediaQuery.sizeOf(context).height * 1;
    final mwidht = MediaQuery.sizeOf(context).width * 1;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Student Details '),
        centerTitle: true,
      ),
      body: SizedBox(
        height: mheight,
        width: mwidht,
        child: Padding(
          padding: const EdgeInsets.only(left: 15, right: 15),
          child: Column(
            children: [
              // customTextFormFeild(
              //   context: context,
              //   labletext: 'name',
              //   controller: nameC,
              // ),
              const SizedBox(
                height: 20,
              ),
              customTextFormFeild(
                context: context,
                labletext: 'rollno',
                controller: rollnoC,
              ),
              const SizedBox(
                height: 20,
              ),
              customTextFormFeild(
                context: context,
                labletext: 'subject',
                controller: subjectsC,
              ),
              const SizedBox(
                height: 20,
              ),
              customTextFormFeild(
                context: context,
                labletext: 'section',
                controller: sectionC,
              ),
              const SizedBox(
                height: 20,
              ),
              customTextFormFeild(
                context: context,
                labletext: 'class',
                controller: classC,
              ),
              const SizedBox(
                height: 20,
              ),
              customTextFormFeild(
                context: context,
                labletext: 'city',
                controller: cityC,
              ),
              const SizedBox(
                height: 20,
              ),
              customTextFormFeild(
                context: context,
                labletext: 'fees',
                controller: feesC,
              ),
              // SizedBox(
              //   height: 20,
              // ),
              // customTextFormFeild(
              //   context: context,
              //   labletext: 'u',
              //   controller: useridC,
              // ),
              const Spacer(),
              BlocListener<AuthCubit, ApiState>(
                listener: (context, state) {
                  if (state.adminAddStdDet != null &&
                      state.navigationFlags['addstudent'] == true &&
                      userName!.isNotEmpty) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AddStudentDetailSuccessfly(),
                      ),
                    );
                    context.read<AuthCubit>().clearNavigationFlag('addstudent');
                    print('pk');
                  }
                  // else if (state.adminAddStdDet != null &&
                  //     state.navigationFlags['addstudent'] == true &&
                  //     userName!.isEmpty) {
                  //   Navigator.pushReplacement(
                  //     context,
                  //     MaterialPageRoute(
                  //       builder: (_) => AdminAddStudnetDet(),
                  //     ),
                  //   );
                  //   context.read<AuthCubit>().clearNavigationFlag('addstudent');
                  //   print('pk1');
                  // }
                },
                child: BlocBuilder<AuthCubit, ApiState>(
                  builder: (context, state) {
                    if (state.isLoadingAdminAddStdDet) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    //  else if (state.adminAddStdDet != null && userName != null) {
                    //   // WidgetsBinding.instance.addPostFrameCallback((_) {});

                    //   // const ScaffoldMessenger(
                    //   //   child: SnackBar(
                    //   //     duration: Duration(seconds: 5),
                    //   //     content: Text('successfully Add Student Details'),
                    //   //   ),
                    //   // );
                    // } else if (state.adminAddStdDet != null && userName == null) {
                    //   WidgetsBinding.instance.addPostFrameCallback((_) {});
                    // }
                    return InkWell(
                      onTap: () {
                        String check;
                        // if (state.signupData?.user?.name == null) {
                        //   check = userName.toString();
                        // } else {
                        //   check = state.signupData!.user!.name.toString();
                        // }
                        context.read<AuthCubit>().adminAddNewStdDet(
                              userid!.toString(),
                              rollnoC!.text,
                              subjectsC!.text,
                              sectionC!.text,
                              classC!.text,
                              cityC!.text,
                              feesC!.text,
                              userid!.toString(),
                            );
                      },
                      child: adminbtn(
                        context: context,
                        btnwidth: 1,
                        text: 'Submit',
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(
                height: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
