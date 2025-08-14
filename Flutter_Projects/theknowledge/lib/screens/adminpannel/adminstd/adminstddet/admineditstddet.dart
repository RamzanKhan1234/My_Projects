import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/customwidget/adminbtn.dart';
import 'package:theknowledge/customwidget/customtextformfeild.dart';

class AdminEditStudentDetails extends StatelessWidget {
  final String? id;
  AdminEditStudentDetails({super.key, this.id});

  final TextEditingController nameC = TextEditingController();
  final TextEditingController rollnoC = TextEditingController();
  final TextEditingController subjectsC = TextEditingController();
  final TextEditingController sectionC = TextEditingController();
  final TextEditingController clasC = TextEditingController();
  final TextEditingController cityC = TextEditingController();
  final TextEditingController feesC = TextEditingController();
  final TextEditingController useridC = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var mHeight = MediaQuery.sizeOf(context).height * 1;
    var mWidth = MediaQuery.sizeOf(context).width * 1;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Update Student Detials'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: BlocBuilder<AuthCubit, ApiState>(
          builder: (context, state) {
            if (state.isLoadingAdminUpdateStdDet) {
              print('hello1');
              return const Center(
                child: CircularProgressIndicator(),
              );
            } else if (state.adminUpdateStdDetM != null) {
              print('hello');
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      height: 300,
                      width: 300,
                      decoration: const BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                      ),
                      child: const Center(
                        child: Text(
                          'Success fully Update Student Details',
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }
            return Column(
              children: [
                SizedBox(
                  height: mHeight * 0.01,
                ),
                customTextFormFeild(
                    context: context,
                    labletext: 'Enter Name',
                    controller: nameC),
                SizedBox(
                  height: mHeight * 0.01,
                ),
                customTextFormFeild(
                    context: context,
                    labletext: 'Enter rollno',
                    controller: rollnoC),
                SizedBox(
                  height: mHeight * 0.01,
                ),
                customTextFormFeild(
                    context: context,
                    labletext: 'Enter Name',
                    controller: nameC),
                SizedBox(
                  height: mHeight * 0.01,
                ),
                customTextFormFeild(
                    context: context,
                    labletext: 'Enter Subject',
                    controller: subjectsC),
                SizedBox(
                  height: mHeight * 0.01,
                ),
                customTextFormFeild(
                    context: context,
                    labletext: 'Enter Section',
                    controller: sectionC),
                SizedBox(
                  height: mHeight * 0.01,
                ),
                customTextFormFeild(
                    context: context,
                    labletext: 'Enter Class',
                    controller: clasC),
                SizedBox(
                  height: mHeight * 0.01,
                ),
                customTextFormFeild(
                    context: context,
                    labletext: 'Enter City',
                    controller: cityC),
                SizedBox(
                  height: mHeight * 0.01,
                ),
                customTextFormFeild(
                    context: context,
                    labletext: 'Enter Fees',
                    controller: feesC),
                SizedBox(
                  height: mHeight * 0.01,
                ),
                customTextFormFeild(
                  context: context,
                  labletext: 'Enter Userid',
                  controller: useridC,
                ),
                SizedBox(
                  height: mHeight * 0.03,
                ),
                InkWell(
                  onTap: () {
                    context.read<AuthCubit>().adminUpdateStdDetCubit(
                          id.toString(),
                          nameC.text,
                          rollnoC.text,
                          subjectsC.text,
                          sectionC.text,
                          clasC.text,
                          cityC.text,
                          feesC.text,
                          useridC.text,
                        );
                  },
                  child: adminbtn(
                    context: context,
                    text: 'Submit',
                    btnwidth: 1,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
