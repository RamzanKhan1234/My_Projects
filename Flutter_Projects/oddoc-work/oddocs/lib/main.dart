// ignore_for_file: unused_import, duplicate_ignore
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:oddoc/checkradiobutton.dart';
import 'package:oddoc/cubit/auth/authcubit_cubit.dart';
import 'package:oddoc/cubit/backimg/backimage_cubit.dart';
import 'package:oddoc/cubit/cardselections/cardcubit_cubit.dart';
import 'package:oddoc/cubit/controolercheck/customcontroller_cubit.dart';
import 'package:oddoc/cubit/datecubit/datecubit_cubit.dart';
import 'package:oddoc/cubit/doctorslist/doctorlist_cubit.dart';
import 'package:oddoc/cubit/documentvarification/documentvarification_cubit.dart';
import 'package:oddoc/cubit/frontimg/frontimg_cubit.dart';
import 'package:oddoc/cubit/profile/profilecubit_cubit.dart';
import 'package:oddoc/cubit/profileimage/profilepicture_cubit.dart';
import 'package:oddoc/cubit/suponsered/suposered_cubit.dart';
import 'package:oddoc/network/apiservices.dart';
import 'package:oddoc/network/repository.dart';
// ignore: unused_import
import 'package:oddoc/pageview.dart';
import 'package:oddoc/screens/CardSelectionScreen/cardselectionscreen1.dart';
import 'package:oddoc/screens/CardSelectionScreen/cardselectionscreen2.dart';
import 'package:oddoc/screens/CardSelectionScreen/cardselectionscreen3.dart';
import 'package:oddoc/screens/Chats/chatthreads.dart';
import 'package:oddoc/screens/DashBoard/dashboard.dart';
import 'package:oddoc/screens/DashBoard/dashboard1.dart';
import 'package:oddoc/screens/DashBoard/dashboardnavbar.dart';
import 'package:oddoc/screens/DocVarification/checkfontandback.dart';
import 'package:oddoc/screens/DocVarification/docvarificationii.dart';
import 'package:oddoc/screens/HomeScreen/homescreen.dart';
import 'package:oddoc/screens/HomeScreen/homescreen2.dart';
import 'package:oddoc/screens/HomeScreen/homescreen3.dart';
import 'package:oddoc/screens/HomeScreen/homescreeniv.dart';
import 'package:oddoc/screens/Login&SignUpScreens/loginscreenv2.dart';
import 'package:oddoc/screens/DocVarification/profilescreen10.dart';
import 'package:oddoc/screens/DocVarification/docvarificationi.dart';
import 'package:oddoc/screens/DocVarification/docvarificationiii.dart';
import 'package:oddoc/screens/Login&SignUpScreens/signupscreen1.dart';
import 'package:oddoc/screens/Login&SignUpScreens/signupscreen1point1.dart';
import 'package:oddoc/screens/Login&SignUpScreens/signupscreen1point2.dart';
import 'package:oddoc/screens/OnBoardScreens/onboard_screen_2.dart';
import 'package:oddoc/screens/Profilecreation/profilecreationi.dart';
import 'package:oddoc/screens/Profilecreation/profilecreationii.dart';
import 'package:oddoc/screens/Profilecreation/profilecreationv.dart';
import 'package:oddoc/screens/DashBoard/aboutus.dart';
import 'package:oddoc/screens/DashBoard/appsetting.dart';
import 'package:oddoc/screens/DashBoard/myearning.dart';
import 'package:oddoc/screens/DashBoard/myearningii.dart';
import 'package:oddoc/screens/DashBoard/myearningiii.dart';
import 'package:oddoc/screens/Sponserd/profilescreen1.dart';
import 'package:oddoc/screens/Sponserd/profilescreen1point1.dart';
import 'package:oddoc/screens/dashboradprofile/profiledashboard.dart';
import 'package:oddoc/screens/zoomindrower/drawers.dart';
import 'package:oddoc/screens/imageslider.dart';
import 'package:oddoc/screens/mainscreen.dart';
import 'package:oddoc/screens/pickimage.dart';
import 'package:oddoc/screens/profilescreentester.dart';
import 'package:oddoc/screens/socialscreen/sociali.dart';
import 'package:oddoc/screens/splash.dart';
import 'package:oddoc/screens/testgraphwidget.dart';
import 'package:oddoc/screens/testwidget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    //Set the fit size (Find your UI design, look at the dimensions of the device screen and fill it in,unit in dp)
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      // Use builder only if you need to use library outside ScreenUtilInit context
      builder: (_, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (context) => DoctorlistCubit(),
              child: Container(),
            ),
            BlocProvider(
              create: (context) => DocumentvarificationCubit(),
              child: Container(),
            ),
            BlocProvider(
              create: (context) => CardcubitCubit(),
              child: Container(),
            ),
            BlocProvider(
              create: (context) => SuposeredCubit(),
              child: Container(),
            ),
            BlocProvider(
              create: (context) => CustomcontrollerCubit(),
              child: Container(),
            ),
            BlocProvider(
              create: (context) => ProfilepictureCubit(),
              child: Container(),
            ),
            BlocProvider(
              create: (context) => AuthcubitCubit(
                  repository: Repository(networkService: ApiService())),
              child: Container(),
            ),
            // BlocProvider(
            //   create: (context) => DatecubitCubit(),
            //   child: Container(),
            // ),
            BlocProvider(
              create: (context) => FrontimgCubit(),
              child: Container(),
            ),
            BlocProvider(
              create: (context) => BackimageCubit(),
              child: Container(),
            ),
            BlocProvider(
              create: (context) => ProfilecubitCubit(),
              child: Container(),
            )
          ],
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'First Method',
            // You can use the library anywhere in the app even in theme
            theme: ThemeData(
              primarySwatch: Colors.blue,
              textTheme: Typography.englishLike2018.apply(fontSizeFactor: 1.sp),
            ),
            home: const Pageviews(),
            // routes: {
            //   "/lastscreen": (context) => const CustomDrower(),
            //   // "/third": (context) => ProFileScreen8(),
            // },
          ),
        );
      },
    );
  }
}
