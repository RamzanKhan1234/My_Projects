import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/screens/adminpannel/adminhomework/adminupdatehwbyid.dart';
import 'package:theknowledge/screens/adminpannel/adminhomework/adminviewpdfhw.dart';

class AdminViewAssigneHomeWorkByClsAndSub extends StatelessWidget {
  final String? cls;
  final String? sub;
  const AdminViewAssigneHomeWorkByClsAndSub({super.key, this.cls, this.sub});

  @override
  Widget build(BuildContext context) {
    var mHeight = MediaQuery.sizeOf(context).height * 1;
    var mWidth = MediaQuery.sizeOf(context).width * 1;
    return Scaffold(
      appBar: AppBar(
        title: const Text('List Pdf'),
      ),
      body: SizedBox(
        height: mHeight,
        width: mWidth,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              BlocBuilder<AuthCubit, ApiState>(
                builder: (context, state) {
                  // print(state.viewassignedhwlloaded);
                  if (state.isLoadingAdminViewListAssigneHomeWork) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  } else if (state.adminViewListAssigneHomeWorkM != null) {
                    final lists = state.adminViewListAssigneHomeWorkM!.list!
                        .map((e) => e.className);
                    print(state);
                    return SizedBox(
                      height: mHeight * 0.8,
                      width: double.infinity,
                      child: ListView.builder(
                        itemCount: lists.length,
                        itemBuilder: (context, index) {
                          var init =
                              state.adminViewListAssigneHomeWorkM!.list![index];
                          String classname = init.className.toString();
                          String subject = init.subject.toString();
                          String date = init.date.toString();
                          String id = init.id.toString();
                          // String  = init.className.toString();
                          // print(classname);
                          return Column(
                            children: [
                              const SizedBox(
                                height: 15,
                              ),
                              InkWell(
                                onTap: () {
                                  print(classname);
                                },
                                child: Container(
                                  height: 70,
                                  width: double.infinity,
                                  decoration: const BoxDecoration(
                                    color: Colors.red,
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          const SizedBox(
                                            width: 15,
                                          ),
                                          Text(id),
                                          const SizedBox(
                                            width: 15,
                                          ),
                                          Text(classname),
                                          const SizedBox(
                                            width: 15,
                                          ),
                                          Text(subject),
                                          const SizedBox(
                                            width: 15,
                                          ),
                                          Text(date),
                                          // const SizedBox(
                                          //   width: 25,
                                          // ),
                                          // Spacer(),
                                          InkWell(
                                            onTap: () {
                                              Navigator.push(
                                                context,
                                                MaterialPageRoute(
                                                  builder: (_) =>
                                                      PdfMain(id: id),
                                                ),
                                              );
                                              print(id);
                                            },
                                            child: Container(
                                              height: 50,
                                              width: 50,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                color: Colors.yellow,
                                              ),
                                              child: const Center(
                                                child: Icon(Icons.note),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(
                                            width: 15,
                                          ),
                                          BlocBuilder<AuthCubit, ApiState>(
                                            builder: (context, state) {
                                              if (state.adminDeleteAssigneHomeWorkByIdM !=
                                                      null &&
                                                  state.adminDeleteAssigneHomeWorkByIdM!
                                                          .deletedId
                                                          .toString() ==
                                                      id.toString()) {
                                                return Container(
                                                  height: 50,
                                                  width: 120,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            15),
                                                    color: Colors.yellow,
                                                  ),
                                                  child: const Center(
                                                    child: Text('delete'),
                                                  ),
                                                );
                                              }
                                              return InkWell(
                                                onTap: () {
                                                  context
                                                      .read<AuthCubit>()
                                                      .adminDeleteAssigneHomeWorkByIdCubit(
                                                          id.toString());
                                                },
                                                child: Container(
                                                  height: 50,
                                                  width: 50,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            15),
                                                    color: Colors.yellow,
                                                  ),
                                                  child: const Center(
                                                    child: Icon(Icons.delete),
                                                  ),
                                                ),
                                              );
                                            },
                                          ),
                                          const SizedBox(
                                            width: 15,
                                          ),
                                          InkWell(
                                            onTap: () {
                                              Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                      builder: (_) =>
                                                          AdminUpdateAssigneHomeWorkPdf(
                                                            id: id,
                                                          )));
                                            },
                                            child: Container(
                                              height: 50,
                                              width: 50,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(15),
                                                color: Colors.yellow,
                                              ),
                                              child: const Center(
                                                child: Icon(Icons.edit),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                    );
                  } else {
                    return InkWell(
                      onTap: () {
                        context
                            .read<AuthCubit>()
                            .adminViewListAssigneHomeWorkCubit(
                              cls.toString(),
                              sub.toString(),
                            );
                      },
                      child: Container(
                        height: 80,
                        width: double.infinity,
                        color: Colors.yellow,
                        child: const Center(
                          child: Text('tap to view list'),
                        ),
                      ),
                    );
                  }
                },
              ),
              const SizedBox(
                height: 15,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
