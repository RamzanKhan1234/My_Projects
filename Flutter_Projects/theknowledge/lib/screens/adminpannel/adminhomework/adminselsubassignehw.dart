import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/screens/adminpannel/adminhomework/adminassignehwf.dart';

class AdminSelectSubjectAssigneHomeWork extends StatelessWidget {
  final String? date;
  final String? cls;
  const AdminSelectSubjectAssigneHomeWork({super.key, this.date, this.cls});

  @override
  Widget build(BuildContext context) {
    var mHeight = MediaQuery.sizeOf(context).height * 1;
    var mWidth = MediaQuery.sizeOf(context).width * 1;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Select Subject Assigne Home Work'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          BlocBuilder<AuthCubit, ApiState>(
            builder: (context, state) {
              if (state.isLoadingAdminViewStdSubByCls) {
                print('hello');
                return const Center(
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                );
              } else if (state.adminViewStdSubByClsM != null) {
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
                        itemCount: state.stdattuniquesub!.length,
                        itemBuilder: (context, index) {
                          return Column(
                            children: [
                              const SizedBox(
                                height: 10,
                              ),
                              Padding(
                                padding:
                                    const EdgeInsets.only(left: 10, right: 10),
                                child: InkWell(
                                  onTap: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (_) =>
                                                AdminAssigneHomeWorkFinal(
                                                  date: date,
                                                  cls: cls,
                                                  sub: state
                                                      .stdattuniquesub![index]
                                                      .toString(),
                                                )));
                                    // context
                                    //     .read<AuthCubit>()
                                    //     .adminViewStdSubByClsAndSubCubit(
                                    //         selectedcls!,
                                    //         state
                                    //             .adminViewStdSubByClsM![
                                    //                 index]
                                    //             .subject
                                    //             .toString());
                                  },
                                  child: Card(
                                    elevation: 4,
                                    child: Container(
                                      height: mHeight * 0.06,
                                      width: mWidth * 0.3,
                                      decoration: BoxDecoration(
                                          color: Colors.blueAccent,
                                          borderRadius:
                                              BorderRadius.circular(15)),
                                      child: Center(
                                        child: customText(
                                          context: context,
                                          text: state.stdattuniquesub![index]
                                              .toString(),
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                        ),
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
                  print(state.selectimgs);
                  context.read<AuthCubit>().adminViewStdSubByClsCubit('2');
                },
                child: Center(
                  child: Container(
                    height: mHeight * 0.6,
                    width: mWidth * 0.7,
                    decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 139, 218, 141),
                        borderRadius: BorderRadius.circular(15)),
                    child: Center(
                      child: customText(
                        context: context,
                        text: 'Select the class',
                        fontSize: 35,
                        fontWeight: FontWeight.bold,
                      ),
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
