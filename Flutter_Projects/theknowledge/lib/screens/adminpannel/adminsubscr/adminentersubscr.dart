import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/customwidget/adminbtn.dart';
import 'package:theknowledge/customwidget/customtextformfeild.dart';

class AdminEnterSubjectScr extends StatelessWidget {
  AdminEnterSubjectScr({super.key});

  final TextEditingController classC = TextEditingController();
  final TextEditingController subjectC = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var mHight = MediaQuery.sizeOf(context).height * 1;
    var mWidth = MediaQuery.sizeOf(context).width * 1;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Enter Subject'),
        centerTitle: true,
      ),
      body: SizedBox(
        height: mHight,
        width: mWidth,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              SizedBox(
                height: mHight * 0.01,
              ),
              customTextFormFeild(
                context: context,
                labletext: 'enter class',
                controller: classC,
              ),
              SizedBox(
                height: mHight * 0.01,
              ),
              customTextFormFeild(
                  context: context,
                  labletext: 'enter subject',
                  controller: subjectC),
              SizedBox(
                height: mHight * 0.5,
              ),
              BlocBuilder<AuthCubit, ApiState>(
                builder: (context, state) {
                  if (state.isLoadingAdminAddSubject) {
                    return adminbtn(
                        context: context,
                        btnwidth: 1,
                        widget: const CircularProgressIndicator());
                  } else if (state.adminAddSubjectM != null) {
                    return InkWell(
                      onTap: () {
                        context
                            .read<AuthCubit>()
                            .adminAddSubjectCubit(classC.text, subjectC.text);
                      },
                      child: adminbtn(
                        context: context,
                        text: 'Successfully Add Subjects',
                        btnwidth: 1,
                      ),
                    );
                  }
                  return InkWell(
                    onTap: () {
                      context
                          .read<AuthCubit>()
                          .adminAddSubjectCubit(classC.text, subjectC.text);
                    },
                    child: adminbtn(
                      context: context,
                      text: 'Add',
                      btnwidth: 1,
                    ),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
