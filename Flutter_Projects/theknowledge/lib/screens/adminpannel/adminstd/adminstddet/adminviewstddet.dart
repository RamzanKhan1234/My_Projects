import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/customwidget/adminbtn.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/screens/adminpannel/adminstd/adminstddet/admineditstddet.dart';
import 'package:theknowledge/utills/utills.dart';

class AdminStudentDeteailsS extends StatelessWidget {
  const AdminStudentDeteailsS({super.key});

  @override
  Widget build(BuildContext context) {
    var mHeight = MediaQuery.sizeOf(context).height * 1;
    var mwidth = MediaQuery.sizeOf(context).width * 1;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin View Student Details'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            height: mHeight * 0.1,
            color: Colors.green,
            width: mwidth,
            child: Row(
              children: [
                SizedBox(
                  width: mwidth * 0.01,
                ),
                customText(context: context, text: 'Name', fontSize: 20),
                SizedBox(
                  width: mwidth * 0.03,
                ),
                customText(context: context, text: 'Roll No', fontSize: 20),
                SizedBox(
                  width: mwidth * 0.01,
                ),
                customText(context: context, text: 'Class', fontSize: 20),
                SizedBox(
                  width: mwidth * 0.03,
                ),
                customText(context: context, text: 'Section', fontSize: 20),
                SizedBox(
                  width: mwidth * 0.02,
                ),
                customText(context: context, text: 'City', fontSize: 20),
                SizedBox(
                  width: mwidth * 0.03,
                ),
                customText(context: context, text: 'Fees', fontSize: 20),
                const Spacer(),
                adminbtn(context: context, text: 'Delete', btnwidth: 0.08),
                SizedBox(
                  width: mwidth * 0.02,
                ),
                adminbtn(context: context, text: 'Edit', btnwidth: 0.06),
                SizedBox(
                  width: mwidth * 0.02,
                ),
              ],
            ),
          ),
          BlocBuilder<AuthCubit, ApiState>(
            builder: (context, state) {
              if (state.isLoadingAdminViewStdDet) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              } else if (state.adminViewStdDetM != null) {
                return SizedBox(
                  height: mHeight * 0.7,
                  width: mwidth,
                  child: ListView.builder(
                    itemCount: state.adminViewStdDetM!.length,
                    itemBuilder: (context, index) {
                      return Column(
                        children: [
                          const SizedBox(
                            height: 10,
                          ),
                          Container(
                            height: mHeight * 0.07,
                            width: mwidth,
                            color: Colors.greenAccent,
                            child: Row(
                              children: [
                                const SizedBox(
                                  width: 5,
                                ),
                                Utils(context).scrollabletext(
                                  context,
                                  0.14,
                                  state.adminViewStdDetM![index].name,
                                  Colors.black,
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Utils(context).scrollabletext(
                                  context,
                                  0.12,
                                  state.adminViewStdDetM![index].rollNo,
                                  Colors.black,
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Utils(context).scrollabletext(
                                  context,
                                  0.13,
                                  state.adminViewStdDetM![index].clas,
                                  Colors.black,
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Utils(context).scrollabletext(
                                  context,
                                  0.13,
                                  state.adminViewStdDetM![index].section,
                                  Colors.black,
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Utils(context).scrollabletext(
                                  context,
                                  0.12,
                                  state.adminViewStdDetM![index].city,
                                  Colors.black,
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                Utils(context).scrollabletext(
                                  context,
                                  0.13,
                                  state.adminViewStdDetM![index].fees
                                      .toString(),
                                  Colors.black,
                                ),
                                const Spacer(),
                                BlocBuilder<AuthCubit, ApiState>(
                                  builder: (context, state) {
                                    if (state.adminViewStdDetM![index].id
                                            .toString() ==
                                        state.adminDeleteStdDetM?.deletedId
                                            .toString()) {
                                      return const Text('Deleted');
                                    }
                                    return InkWell(
                                      onTap: () {
                                        context
                                            .read<AuthCubit>()
                                            .adminDeleteStdDetCubit(state
                                                .adminViewStdDetM![index].id
                                                .toString());
                                      },
                                      child: const Icon(Icons.delete),
                                    );
                                  },
                                ),
                                SizedBox(
                                  width: mwidth * 0.065,
                                ),
                                InkWell(
                                  onTap: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (_) =>
                                                AdminEditStudentDetails(
                                                  id: state
                                                      .adminViewStdDetM![index]
                                                      .id
                                                      .toString(),
                                                )));
                                  },
                                  child: const Icon(Icons.edit),
                                ),
                                SizedBox(
                                  width: mwidth * 0.04,
                                )
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                );
              }
              return InkWell(
                onTap: () {
                  context.read<AuthCubit>().adminViewStdDetCubit();
                },
                child: Container(
                  height: 50,
                  width: 200,
                  color: Colors.black,
                ),
              );
            },
          )
        ],
      ),
    );
  }
}
