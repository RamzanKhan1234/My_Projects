// import 'package:flutter/material.dart';
// import 'package:fluttertoast/fluttertoast.dart';
// import 'package:oddoc/cubit/suponsered/suposered_state.dart';
// import 'package:oddoc/models/supponsered.dart';
// import 'package:oddoc/network/apiservices.dart';
// import 'package:oddoc/screens/Profilecreation/profilecreationi.dart';

// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:oddoc/cubit/suponsered/suposered_state.dart';
import 'package:oddoc/network/apiservices.dart';
import 'package:oddoc/screens/Sponserd/profilescreen1point1.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SuposeredCubit extends Cubit<SuposeredState> {
  SuposeredCubit() : super(SuposeredInitial());

  String? suponsername;
  String? suponserimage;
  String? suponserfullname;
  String? suponserfirstname;

  // Future<void> getname(String suponseredname) async {
  //   emit(SuposeredUserName(suponseredname));
  //   SharedPreferences pref = await SharedPreferences.getInstance();
  //   String name = pref.getString(suponseredname) ?? "hello";
  //   if (name.isNotEmpty) {
  //     print(name.toString());
  //     emit(SuposeredLoadedName(name));
  //   } else {
  //     emit(SuposeredLoadedName(name));
  //     print(name.toString());
  //   }
  // }

  // Future<void> getnames() async {
  //   SharedPreferences prefe = await SharedPreferences.getInstance();
  //   String name = prefe.getString(gname.toString()) ?? "hello";
  //   if (name.isNotEmpty) {
  //     print(name.toString());
  //     emit(SuposeredLoadedName(name));
  //   } else {
  //     emit(SuposeredLoadedName(name));
  //     print(name.toString());
  //   }
  // }
  // RegExp underscoreOnlyRegExp = RegExp(r'^_+$');

  suponsere(String suponsered, BuildContext context) {
    if (suponsered.isEmpty) {
      Fluttertoast.showToast(msg: "fill the feild");
    } else if (suponsered.contains(' ')) {
      Fluttertoast.showToast(msg: "remove spaces");
    } else if (RegExp(r'[!@#%^&*(),.?":{}|<>]').hasMatch(suponsered)) {
      Fluttertoast.showToast(msg: "cannot use any special characters.");
    } else {
      emit(SuposeredLoadingState());
      ApiService().suponsere(suponsered).then((value) async {
        emit(SuposeredLoadedState(value));
        if (value != null) {
          print("${value.data!.userPicture}");
          print("${value.data!.username}");
          print("${value.message}");
          print("this suponserfull name: ${value.data!.fullName}");
          print("this is suponserfirst name: ${value.data!.firstName}");

          suponsername = value.data!.username.toString();
          suponserimage =
              "http://odservices.oddial.com/${value.data!.userPicture.toString()}";
          suponserfullname = value.data!.fullName.toString();
          suponserfirstname = value.data!.firstName;
          // getusername(value.username);
          // getimages(value.userPicture);
          // if (value.username.toString() == "adnan_dogar") {
          if (value.data!.username.toString() != "null") {
            Fluttertoast.showToast(msg: "go to next screen");
            Navigator.push(context,
                MaterialPageRoute(builder: (_) => const ProfileScreen1Pont1()));
          } else if (value.message.toString().isNotEmpty) {
            Fluttertoast.showToast(msg: "user not found");
            print("cubit function: ${value.message}");
          }
        } else {
          Fluttertoast.showToast(msg: "please fill the feild");
        }
        emit(SuposeredLoadedName(value!.data!.username.toString()));
      }).onError((error, stackTrace) {
        print(error.toString());
        emit(SuposeredErrorgState(error.toString()));
      });
    }
  }

  Future<void> storesponsername() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('suponser', suponsername.toString());
    String? suponser = pref.getString('suponser');
    print(suponser);
    if (suponser != null) {
      print("store the token value : $suponser");
    } else {
      print("do not store the token");
    }
  }

  secondpage() {
    emit(SuponseredUserName(suponsername.toString(), suponserimage.toString(),
        suponserfullname.toString()));
    // emit(SuposeredPictureState(suponserimage.toString()));
    print(suponsername);
    print(suponserimage);
  }

  // Future<void> storedata() async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   prefs.setString("globalname", gname!);
  //   print("the value is store");
  // }

  // Future<void> checkdata() async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   String? storedvalue = prefs.getString('globalname');

  //   print(storedvalue);

  //   if (storedvalue != null) {
  //     print("value is store into sharedprefference: $storedvalue");
  //   } else {
  //     print("value is not stored into sharedprfference");
  //   }
  // }

  // check() async {
  //   SharedPreferences pref = await SharedPreferences.getInstance();
  //   String? checkvalue = pref.getString('globalname');
  //   print(checkvalue);
  // }

  // getusername(String? name) {
  //   emit(SuposeredUserName(name!));
  //   print(name);
  // }

  // getimages(String? image) {
  //   emit(SuposeredPicture(image!));
  //   print(image);
  // }
}
