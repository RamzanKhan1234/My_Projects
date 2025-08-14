import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/apirepositry.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:theknowledge/customwidget/adminbtn.dart';
import 'package:theknowledge/customwidget/customtext.dart';
import 'package:theknowledge/screens/adminpannel/adminhomework/adminselclsassignehw.dart';

class AdminAddStdHomeWorkDate extends StatelessWidget {
  const AdminAddStdHomeWorkDate({super.key});

  // Method to open the date picker
  @override
  Widget build(BuildContext context) {
    var mHeight = MediaQuery.sizeOf(context).height * 1;
    DateTime? selectedDate;
    String? navigatedate;
    return BlocProvider(
      create: (context) => AuthCubit(ApiRepository()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Select Date'),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.only(left: 10, right: 10),
          child: Column(
            children: [
              SizedBox(
                height: mHeight * 0.05,
              ),
              BlocBuilder<AuthCubit, ApiState>(
                builder: (context, state) {
                  if (state.adminSelectTeachAttDate != null) {
                    return Row(
                      children: [
                        customText(
                            context: context,
                            text: state.adminSelectTeachAttDate,
                            fontSize: 40,
                            fontWeight: FontWeight.bold),
                        InkWell(
                          onTap: () async {
                            final DateTime? pickedDate = await showDatePicker(
                              context: context,
                              initialDate: selectedDate ?? DateTime.now(),
                              firstDate: DateTime(2000),
                              lastDate: DateTime(2101),
                            );
                            if (pickedDate != null &&
                                pickedDate != selectedDate) {
                              selectedDate = pickedDate;

                              navigatedate =
                                  '${selectedDate!.year}-${selectedDate!.month}-${selectedDate!.day}';
                              // ignore: use_build_context_synchronously
                              context
                                  .read<AuthCubit>()
                                  .adminSelectTeachAttDateCubit(
                                      navigatedate.toString());
                            }
                          },
                          child: Container(
                            height: 50,
                            width: 200,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: Colors.blueAccent,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: const Text(
                              'Tap ReSelect Date',
                              style:
                                  TextStyle(color: Colors.white, fontSize: 16),
                            ),
                          ),
                        ),
                      ],
                    );
                  }
                  return InkWell(
                    onTap: () async {
                      final DateTime? pickedDate = await showDatePicker(
                        context: context,
                        initialDate: selectedDate ?? DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2101),
                      );
                      if (pickedDate != null && pickedDate != selectedDate) {
                        selectedDate = pickedDate;

                        navigatedate =
                            '${selectedDate!.year}-${selectedDate!.month}-${selectedDate!.day}';
                        // ignore: use_build_context_synchronously
                        context.read<AuthCubit>().adminSelectTeachAttDateCubit(
                            navigatedate.toString());
                      }
                    },
                    child: Container(
                      height: 50,
                      width: 200,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.blueAccent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'Tap to select date',
                        style: TextStyle(color: Colors.white, fontSize: 16),
                      ),
                    ),
                  );
                },
              ),
              SizedBox(
                height: mHeight * 0.4,
              ),
              const SizedBox(height: 20),
              if (selectedDate != null)
                Text(
                  'Selected Date: ${selectedDate!.year}-${selectedDate!.month.toString().padLeft(2, '0')}-${selectedDate!.day.toString().padLeft(2, '0')}',
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
              BlocBuilder<AuthCubit, ApiState>(
                builder: (context, state) {
                  if (state.adminSelectTeachAttDate != null) {
                    return InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => AdminSelectClassAssigneStudentHW(
                              date: state.adminSelectTeachAttDate,
                            ),
                          ),
                        );
                      },
                      child: adminbtn(
                        context: context,
                        btnwidth: 1,
                        text: 'Next Page',
                        btnclr: Colors.blue,
                      ),
                    );
                  }
                  return adminbtn(
                    context: context,
                    btnwidth: 1,
                    text: 'Please Select The Date',
                    btnclr: Colors.blue,
                  );
                },
              ),
              InkWell(
                onTap: () {
                  ApiRepository().adminViewAllStudentSubjectFn();
                },
                child: const Text('hello'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
