import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/screens/adminpannel/adminhomework/adminviewassingelisthw.dart';

class AdminSelectSubjectViewHomeWork extends StatelessWidget {
  final String? cls;
  const AdminSelectSubjectViewHomeWork({super.key, this.cls});

  @override
  Widget build(BuildContext context) {
    print(cls.toString());
    var mHeight = MediaQuery.sizeOf(context).height * 1;
    var mWidth = MediaQuery.sizeOf(context).width * 1;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Select Class View Subject Home Work'),
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          BlocBuilder<AuthCubit, ApiState>(
            builder: (context, state) {
              if (state.isLoadingAdminViewSubByClsAssigneHomeWork) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              } else if (state.adminViewSubByClsAssigneHomeWorkM != null) {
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
                        itemCount:
                            state.uniquestdsubbyclsassignehomework!.length,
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
                                              AdminViewAssigneHomeWorkByClsAndSub(
                                                cls: cls,
                                                sub: state
                                                    .uniquestdsubbyclsassignehomework![
                                                        index]
                                                    .toString(),
                                              )));
                                  // context
                                  //     .read<AuthCubit>()
                                  //     .adminViewStdSubByClsCubit(
                                  //       '${state.stdattuniquecls![index].toString()}',
                                  //     );
                                  // selectedcls = state
                                  //     .stdattuniquecls![index]
                                  //     .toString();
                                  // print(selectedcls);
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
                                            .uniquestdsubbyclsassignehomework![
                                                index]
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
                      .adminViewSubByClsHomeWorkCubit(cls.toString());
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
