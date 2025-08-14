import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/apirepositry.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_cubit.dart';
import 'package:theknowledge/cubit/teacher_cubit/teacher_cubit.dart';
import 'package:theknowledge/screens/adminpannel/adminhome/admhome.dart';
import 'package:theknowledge/screens/adminpannel/adminteacher/teacherattendance/adminstoreteachattendance.dart';
import 'package:theknowledge/screens/adminpannel/adminteacher/teacherdetails/adminaddteacherdet.dart';
import 'package:theknowledge/screens/adminpannel/adminteacher/teacherdetails/adminupdateteacherdet.dart';
import 'package:theknowledge/screens/adminpannel/adminteacher/teacherdetails/adminviewteacherdet.dart';
import 'package:theknowledge/screens/adminpannel/assignsub/assingedpra.dart';
import 'package:theknowledge/screens/adminpannel/studentattendance/selectclass.dart';
import 'package:theknowledge/screens/adminpannel/studentattendance/selectsection.dart';
import 'package:theknowledge/screens/adminpannel/studentattendance/studentattendance.dart';
import 'package:theknowledge/screens/teachers/teacherhome/teacherhome.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AuthCubit(ApiRepository()),
        ),
        BlocProvider(
          create: (context) => TeacherCubit(ApiRepository()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: AdminUpdateTeacherDet(),
      ),
    );
  }
}
