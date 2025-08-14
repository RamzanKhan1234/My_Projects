import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';

class AdminAssigneHomeWorkFinal extends StatelessWidget {
  final String? date;
  final String? cls;
  final String? sub;
  const AdminAssigneHomeWorkFinal({super.key, this.date, this.cls, this.sub});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Image Gallery'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            BlocBuilder<AuthCubit, ApiState>(
              builder: (context, state) {
                if (state.selectimgs != null && state.selectimgs!.isNotEmpty) {
                  // print(state.errorassignedhomework);
                  return
                      // Center(
                      //   child: state.pdfimage != null
                      //       ? Image.memory(state.pdfimage!)
                      //       : Text('No image to display'),
                      // );

                      Container(
                    width: double.infinity,
                    height: MediaQuery.sizeOf(context).height * 0.75,
                    decoration: BoxDecoration(
                      // color: const Color.fromARGB(255, 231, 226, 228),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: ListView.builder(
                      itemCount: state.selectimgs!.length,
                      itemBuilder: (context, index) {
                        print(state.selectimgs);
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Center(
                            child:
                                Image.file(File(state.selectimgs![index].path)),
                          ),
                        );
                      },
                    ),
                  );
                } else {
                  return Container(
                    width: double.infinity,
                    height: MediaQuery.sizeOf(context).height * 0.75,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 231, 226, 228),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Center(
                      child: Text('no select images'),
                    ),
                  );
                }
              },
            ),
            const SizedBox(
              height: 20,
            ),
            SingleChildScrollView(
              child: Column(
                children: [
                  InkWell(
                    onTap: () {
                      context.read<AuthCubit>().selectMultiImagesStd();
                    },
                    child: Container(
                      height: MediaQuery.sizeOf(context).height * 0.05,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Center(
                        child: Text('Add Images'),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  BlocBuilder<AuthCubit, ApiState>(
                    builder: (context, state) {
                      if (state.selectimgs != null &&
                          state.selectimgs!.isNotEmpty) {
                        return InkWell(
                          onTap: () {
                            context.read<AuthCubit>().convertImagesToPdfStd();
                          },
                          child: Container(
                            height: MediaQuery.sizeOf(context).height * 0.05,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Center(
                              child: Text(
                                'convert into pdf',
                              ),
                            ),
                          ),
                        );
                      } else {
                        return Container();
                      }
                    },
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  BlocBuilder<AuthCubit, ApiState>(
                    builder: (context, state) {
                      print('pdfimage/${state.pdfimage}');
                      if (state.pdfimage != null) {
                        return InkWell(
                          onTap: () {
                            context.read<AuthCubit>().adminAssigneHomeWorkCubit(
                                cls.toString(),
                                sub.toString(),
                                date.toString(),
                                state.pdfimage!);
                          },
                          child: BlocBuilder<AuthCubit, ApiState>(
                            builder: (context, state) {
                              return Container(
                                height:
                                    MediaQuery.sizeOf(context).height * 0.05,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Center(
                                  child: Text(
                                    'upload Home Work',
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      } else {
                        return BlocBuilder<AuthCubit, ApiState>(
                          builder: (context, state) {
                            if (state.isLoadingAdminAssigneHomeWork) {
                              return const Center(
                                  child: CircularProgressIndicator());
                            } else if (state.adminAssigneHomeWorkM != null) {
                              return Container(
                                height:
                                    MediaQuery.sizeOf(context).height * 0.05,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: Colors.red,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Center(
                                  child: Text(
                                    'upload Successfully',
                                  ),
                                ),
                              );
                            }
                            return Container();
                          },
                        );
                      }
                    },
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
