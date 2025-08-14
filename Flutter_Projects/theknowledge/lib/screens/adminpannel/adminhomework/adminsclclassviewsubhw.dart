import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/screens/adminpannel/adminhomework/adminselsubviewhw.dart';

class AdminSelectClassViewSubjectHomeWork extends StatelessWidget {
  const AdminSelectClassViewSubjectHomeWork({super.key});

  @override
  Widget build(BuildContext context) {
    var mHeight = MediaQuery.sizeOf(context).height * 1;
    var mWidth = MediaQuery.sizeOf(context).width * 1;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Select Class View Subject Home Work'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          BlocBuilder<AuthCubit, ApiState>(
            builder: (context, state) {
              if (state.isLoadingAdminViewAllAssigneHomeWorkList) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              } else if (state.adminViewAllAssigneHomeWorkListM != null) {
                return Center(
                  child: Card(
                    elevation: 7,
                    child: Container(
                      height: mHeight * 0.6,
                      width: mWidth * 0.7,
                      decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 139, 218, 141),
                          borderRadius: BorderRadius.circular(15)),
                      child: ListView.builder(
                        itemCount: state.uniquestdclsviewassignehw!.length,
                        itemBuilder: (context, index) {
                          return Column(
                            children: [
                              const SizedBox(
                                height: 15,
                              ),
                              InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          AdminSelectSubjectViewHomeWork(
                                        cls: state
                                            .uniquestdclsviewassignehw![index]
                                            .toString(),
                                      ),
                                    ),
                                  );
                                },
                                child: Card(
                                  elevation: 4,
                                  child: Container(
                                    height: mHeight * 0.08,
                                    width: mWidth * 0.3,
                                    decoration: BoxDecoration(
                                        color: Colors.blueAccent,
                                        borderRadius:
                                            BorderRadius.circular(15)),
                                    child: Center(
                                      child: customText(
                                        context: context,
                                        text: state
                                            .uniquestdclsviewassignehw![index]
                                            .toString(),
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                );
              }
              return InkWell(
                onTap: () {
                  context
                      .read<AuthCubit>()
                      .adminViewAllListAssigneHomeWorkCubit();
                },
                child: Center(
                  child: Container(
                    height: mHeight * 0.6,
                    width: mWidth * 0.7,
                    // width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 139, 218, 141),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Center(
                      child: customText(
                          context: context,
                          text: 'Data Not Fetch',
                          fontSize: 24,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
