import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/customwidget/adminbtn.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/customwidget/customtextformfeild.dart';

class AdminUpdateTeacherDet extends StatelessWidget {
  AdminUpdateTeacherDet({
    super.key,
  });

  final String? id = '7';
  final TextEditingController ageC = TextEditingController();
  final TextEditingController teacheridC = TextEditingController();
  final TextEditingController addressC = TextEditingController();
  final TextEditingController cnicC = TextEditingController();
  final TextEditingController tIdC = TextEditingController();
  final TextEditingController salleryC = TextEditingController();
  final TextEditingController emptyC = TextEditingController();
  final TextEditingController userIdC = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final mheight = MediaQuery.sizeOf(context).height * 1;
    final mwidht = MediaQuery.sizeOf(context).width * 1;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Update Teacher Details'),
      ),
      body: SizedBox(
        height: mheight,
        width: mwidht,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(left: 10, right: 10),
            child: Column(
              children: [
                InkWell(
                  onTap: () {
                    // context.read<AuthCubit>().adminUpudateTeacherDetM('3','','','','','','',);
                  },
                  child: Container(
                    height: 200,
                    width: 200,
                    color: Colors.yellow,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                customTextFormFeild(
                  context: context,
                  labletext: 'Enter Age',
                  controller: ageC,
                ),
                const SizedBox(
                  height: 20,
                ),
                customTextFormFeild(
                  context: context,
                  labletext: 'Enter Teacherid',
                  controller: teacheridC,
                ),
                const SizedBox(
                  height: 15,
                ),
                customTextFormFeild(
                  context: context,
                  labletext: 'Enter Address',
                  controller: addressC,
                ),
                const SizedBox(
                  height: 15,
                ),
                customTextFormFeild(
                  context: context,
                  labletext: 'Enter Cnic',
                  controller: cnicC,
                ),
                const SizedBox(
                  height: 15,
                ),
                customTextFormFeild(
                  context: context,
                  labletext: 'Enter teacher ID',
                  controller: tIdC,
                ),
                customTextFormFeild(
                  context: context,
                  labletext: 'Enter emptyc',
                  controller: emptyC,
                ),
                // customTextFormFeild(context: context,labletext: 'Enter Age',controller:ageC),
                const SizedBox(
                  height: 15,
                ),
                BlocBuilder<AuthCubit, ApiState>(
                  builder: (context, state) {
                    if (state.isLoadingFrontCnic) {
                      Container(
                        height: mheight * 0.4,
                        width: mwidht * 0.5,
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Center(
                          child: CircularProgressIndicator(),
                        ),
                      );
                    } else if (state.frontcnic != null) {
                      return Container(
                        height: mheight * 0.4,
                        width: mwidht * 0.5,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Image.file(File(state.frontcnic!.path)),
                        // child: Image.asset(
                        //   state.frontcnic!.path,
                        //   fit: BoxFit.fill,
                        // ),
                      );
                    }
                    return InkWell(
                      onTap: () {
                        context.read<AuthCubit>().frontCnicImg();
                      },
                      child: Container(
                        height: mheight * 0.4,
                        width: mwidht * 0.5,
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Center(
                          child: customText(
                            context: context,
                            text: 'Front Cnic',
                            textclr: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(
                  height: 15,
                ),
                BlocBuilder<AuthCubit, ApiState>(
                  builder: (context, state) {
                    if (state.isLoadingBackCnic) {
                      Container(
                        height: mheight * 0.4,
                        width: mwidht * 0.5,
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Center(
                          child: CircularProgressIndicator(),
                        ),
                      );
                    } else if (state.backCnic != null) {
                      return Container(
                        height: mheight * 0.4,
                        width: mwidht * 0.5,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Image.file(File(state.backCnic!.path)),
                        // child: Image.asset(
                        //   state.frontcnic!.path,
                        //   fit: BoxFit.fill,
                        // ),
                      );
                    }
                    return InkWell(
                      onTap: () {
                        context.read<AuthCubit>().backCnicImg();
                      },
                      child: Container(
                        height: mheight * 0.4,
                        width: mwidht * 0.5,
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Center(
                          child: customText(
                            context: context,
                            text: 'Back Cnic',
                            textclr: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(
                  height: 15,
                ),
                BlocBuilder<AuthCubit, ApiState>(
                  builder: (context, state) {
                    if (state.teacherDoc != null &&
                        state.teacherDoc!.isNotEmpty) {
                      return Column(
                        children: [
                          Container(
                            height: mheight * 0.4,
                            width: mwidht * 0.5,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: ListView.builder(
                              itemCount: state.teacherDoc!.length,
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Center(
                                    child: Image.file(
                                      File(state.teacherDoc![index].path),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(
                            height: 15,
                          ),
                          InkWell(
                            onTap: () {
                              context.read<AuthCubit>().convertImagesToPdf();
                            },
                            child: adminbtn(
                              context: context,
                              text: 'confirm',
                            ),
                          )
                        ],
                      );
                    } else if (state.docConvert != null) {
                      print('hello');
                      print(state.docConvert);
                      return Container(
                        height: mheight * 0.4,
                        width: mwidht * 0.5,
                        decoration: BoxDecoration(
                          color: Colors.deepPurple,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.done,
                            size: 100,
                            color: Colors.white,
                          ),
                        ),
                      );
                    }
                    return InkWell(
                      onTap: () {
                        context.read<AuthCubit>().selectMultiImage();
                      },
                      child: Container(
                        height: mheight * 0.4,
                        width: mwidht * 0.5,
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 210, 199, 199),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.file_upload,
                              size: 100,
                            ),
                            Center(
                              child: customText(
                                context: context,
                                text: 'Attached all Digree/Certificate',
                                // textclr: Colors.,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(
                  height: 15,
                ),
                BlocBuilder<AuthCubit, ApiState>(
                  builder: (context, state) {
                    return InkWell(
                      onTap: () {
                        context.read<AuthCubit>().adminUpudateTeacherDetM(
                              id.toString(),
                              ageC.text,
                              teacheridC.text,
                              addressC.text,
                              cnicC.text,
                              salleryC.text,
                              '11221',
                              state.frontcnic!,
                              state.backCnic!,
                              state.docConvert!,
                            );
                      },
                      child: BlocBuilder<AuthCubit, ApiState>(
                        builder: (context, state) {
                          if (state.isLoadingAdminAddTeacherDet) {
                            return adminbtn(
                              context: context,
                              btnwidth: 1,
                              widget: const CircularProgressIndicator(),
                            );
                          } else if (state.adminAddTeacherDetM != null) {
                            return adminbtn(
                              context: context,
                              btnwidth: 1,
                              text: 'Successfully Upload',
                            );
                          }
                          return adminbtn(
                            context: context,
                            btnwidth: 1,
                            text: 'sumbit',
                          );
                        },
                      ),
                    );
                  },
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
