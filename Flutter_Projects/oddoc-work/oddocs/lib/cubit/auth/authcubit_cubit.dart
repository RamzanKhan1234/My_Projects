// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:oddoc/models/emailvalidate.dart';
import 'package:oddoc/models/loginmodel.dart';
import 'package:oddoc/models/userregistration.dart';
import 'package:oddoc/network/apiservices.dart';
import 'package:oddoc/network/repository.dart';
import 'package:oddoc/screens/Login&SignUpScreens/signupscreen1point2.dart';
// import 'package:fluttertoast/fluttertoast.dart';
import 'package:oddoc/screens/Login&SignUpScreens/signupscreen2.dart';
import 'package:oddoc/screens/Sponserd/profilescreen1.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'authcubit_state.dart';

class AuthcubitCubit extends Cubit<AuthcubitState> {
  final Repository repository;

  AuthcubitCubit({required this.repository}) : super(AuthcubitInitial());

  String? userregistrationemail;
  String? userregistrationpassward;
  String? userregistrationname;
  String? storetoken;
  String? message;

  // userLogin(String name, String email, BuildContext context) {
  //   print(name);
  //   print(email);
  //   if (name.isEmpty || email.isEmpty) {
  //     emit(
  //       Loginerror("please fill the feilds"),
  //     );
  //     Fluttertoast.showToast(msg: "plesae all the feilds");
  //   } else {
  //     emit(LoginLoading());
  //     emit(LoginLoaded());
  //     Navigator.push(
  //         context, MaterialPageRoute(builder: (_) => const ProFileScreen1()));
  //     // Fluttertoast.showToast(msg: "Go to nextpage");
  //   }
  // }

  userLogin(String email, String password, BuildContext context) {
    if (email.isEmpty || password.isEmpty) {
      Fluttertoast.showToast(msg: "please fill the feild");
    } else {
      emit(LoginLoading());
      ApiService().userlogin(email, password).then((value) {
        emit(LoginLoaded(value));
        if (value != null) {
          print("${value.message}");
          // print("${value.token}");
          storetoken = value.token.toString();
          message = value.message.toString();
          print("${value.token}");
          if (value.message.toString() == "Login successful") {
            Fluttertoast.showToast(msg: "go to next screen");
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => const ProFileScreen1()));
          } else if (value.error.toString() == "Invalid credentials") {
            Fluttertoast.showToast(msg: "correct the email or password");
            print("${value.error}");
          }
        } else {
          Fluttertoast.showToast(msg: "please fill the feild");
        }
      }).onError((error, stackTrace) {
        print(error.toString());
        emit(Loginerror("error"));
      });
    }
  }

  Future<void> storeToken() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('token', storetoken.toString());
    pref.setString('message', message.toString());

    String? checktoken = pref.getString('token');
    String? checkmessage = pref.getString('message');
    print(checktoken);
    print(checkmessage);
    if (checktoken != null) {
      print("store the token value : $checktoken");
    } else {
      print("do not store the token");
    }
  }

  // userSignupfirst(String email, BuildContext context) {
  //   if (email.isEmpty) {
  //     Fluttertoast.showToast(msg: "plesae enter email");
  //   } else {
  //     userregistrationemail = email;
  //     // print(userregistrationemail);
  //     Navigator.push(
  //         context, MaterialPageRoute(builder: (_) => const SignUpScreen2()));
  //     // emit(LoginLoaded());
  //     Fluttertoast.showToast(msg: "Go to nextpage");
  //   }
  // }
  userEmailCheck(String email, BuildContext context) {
    if (email.isEmpty) {
      Fluttertoast.showToast(msg: 'please fill the feild');
    } else if (!email.contains("@gmail.com")) {
      Fluttertoast.showToast(msg: 'Use @gmail.com');
    } else if (email.contains(' ')) {
      Fluttertoast.showToast(msg: 'remove space between email');
    } else {
      emit(EmailLoading());
      ApiService().checkUserEmail(email).then((value) {
        emit(EmailLoaded(value));
        print(value!.isSuccess.toString());
        // print("${value.isSuccess.toString()}");
        if (value.isSuccess.toString() == "false") {
          userregistrationemail = email;
          print("userEmailCheck here: $userregistrationemail");
          Fluttertoast.showToast(msg: "go to next screen");
          Navigator.push(context,
              MaterialPageRoute(builder: (_) => const SignUpScreen2()));
        } else if (value.isSuccess.toString() == "true") {
          Fluttertoast.showToast(msg: "email is alredy exist...");
        }
      }).onError((error, stackTrace) {
        print(error.toString());
        emit(Loginerror("error"));
      });
    }
  }

  userSignupsecond(
      String password, String retypepassword, BuildContext context) {
    if (password.isEmpty || retypepassword.isEmpty) {
      Fluttertoast.showToast(msg: "plesae fill both feild");
    } else if (password != retypepassword) {
      Fluttertoast.showToast(msg: "password do not match");
    } else if (!password.contains(RegExp(r'[a-zA-Z]')) ||
        !password.contains(RegExp(r'[0-9]'))) {
      Fluttertoast.showToast(msg: "use atleast one alphabet or character");
    } else if (!password.contains(RegExp(r'[a-zA-Z]')) ||
        !password.contains(RegExp(r'[a-zA-Z]'))) {
      Fluttertoast.showToast(msg: "use atleast one alphabet or character");
    } else if (password.length < 8) {
      Fluttertoast.showToast(msg: 'password must be contain 8 characters');
    } else {
      userregistrationpassward = password;
      // print(userregistrationemail);
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const SignupScreen1point2(),
        ),
      );
      // emit(LoginLoaded());
      Fluttertoast.showToast(msg: "Go to nextpage");
    }
  }

  emailpasswrodcheck() {
    print(userregistrationemail);
    print(userregistrationpassward);
  }

  userRegistration(String username, BuildContext context) {
    if (username.isEmpty) {
      Fluttertoast.showToast(msg: "plesae fill both feild");
    } else {
      emit(SignupLoading());
      ApiService()
          .userSignUp(userregistrationemail.toString(),
              userregistrationpassward.toString(), username.toString())
          .then((value) {
        emit(SignupLoadedState(value));
        print(value!.token.toString());
        // print(value.message.toString());
        // print(value.token.toString());
        // print(value.message.toString());
        storetoken = value.token.toString();
        //     if (value.message.toString() == "User registered successfully") {
        //       Fluttertoast.showToast(msg: "go to next screen");
        //       Navigator.push(
        //         context,
        //         MaterialPageRoute(
        //           builder: (_) => const ProFileScreen1(),
        //         ),
        //       );
        //     } else if (value.message.toString() == "Email already exists.") {
        //       Fluttertoast.showToast(msg: "Email already exists");
        //       print(value.message.toString());
        //     } else if (value.message.toString() == "Name already exists.") {
        //       Fluttertoast.showToast(msg: "Name already exists");
        //       print(value.message.toString());
        //     }
        //   }).onError((error, stackTrace) {
        //     print(error.toString());
        //     emit(Loginerror("error"));
      });
    }
  }

  storevalue(String? value) {
    emit(Loginstoretoken(value!));
    // storedvalue(value);
    print(value);
  }

  Future<void> storedvalue(String? value) async {
    SharedPreferences preferences = await SharedPreferences.getInstance();
    preferences.setString("this is the value", value ?? "hello");
  }

  Future<String?> retrievevalue() async {
    SharedPreferences preferences = await SharedPreferences.getInstance();

    print(preferences.getString("$preferences").toString());
    return null;
  }

  // usercheck(String email, String password) {
  //   print(email);
  //   print(password);\
  // }

  // void changeEmail(String email) {
  //   emit(SingupLoading(email));
  //   // print(email);
  //   if (email.isEmpty) {
  //     print("please enter you email");
  //   } else {
  //     print("varify you email");
  //   }
  // }

  // userSign(String email, String password) {
  //   emit(SingupLoading());
  //   ApiService().userSignup(email, password).then((value) {
  //     emit(SignupLoaded(value!));
  //     print("${value.token}");
  //   }).onError((error, stackTrace) {
  //     print(error.toString());
  //     emit(Loginerror());
  //   });
  // }

  forgetPassword(
      String passwrod, String retypepasswrod, BuildContext context) async {
    print(passwrod);
    print(retypepasswrod);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ProFileScreen1(),
      ),
    );
  }
}
