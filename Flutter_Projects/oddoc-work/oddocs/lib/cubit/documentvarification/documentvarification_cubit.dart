// ignore_for_file: avoid_print

import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:oddoc/models/documentvarification.dart';
import 'package:oddoc/network/apiservices.dart';
import 'package:oddoc/screens/DocVarification/docvarificationii.dart';
import 'package:oddoc/screens/DocVarification/profilescreen10.dart';

part 'documentvarification_state.dart';

enum RadioButtonOption {
  option1,
  option2,
}

class DocumentvarificationCubit extends Cubit<DocumentvarificationState> {
  DocumentvarificationCubit() : super(DocumentvarificationInitial());

  File? frontimage;
  File? backtimage;
  String? gcard;
  String? gcountry;

  cardid(String idcard) {
    gcard = idcard;
    emit(DocumentDrivingLoading());
    emit(DocumentPassportLoading());
    // emit(DocumentPassport(""));
    // emit(DocumentDriving(""));
    emit(DocumentIdCard(gcard.toString()));
    print("the vaue of idcard ${gcard.toString()}");
  }

  checks() {
    emit(DocumentPassportLoading());
  }

  passport(String passport) {
    gcard = passport;
    emit(DocumentIdCardLoading());
    emit(DocumentPassportLoading());
    emit(DocumentPassport(gcard.toString()));
    // emit(DocumentDriving(""));
    // emit(DocumentIdCard(""));
    print("the vaue of idcard ${passport.toString()}");
  }

  driving(String driving) {
    gcard = driving;
    emit(DocumentIdCardLoading());
    emit(DocumentPassportLoading());
    emit(DocumentDriving(gcard.toString()));
    print("the vaue of idcard ${driving.toString()}");
  }

  selectcountry(String country, BuildContext context) {
    if (country.isEmpty) {
      Fluttertoast.showToast(msg: "fill the feild");
    } else {
      Navigator.push(
          context, MaterialPageRoute(builder: (_) => const ProFileScreen7()));
      gcountry = country;
      print("this is selectcountry : $gcountry");
    }
  }

  // passport(String passport) {
  //   print(idcard.toString());
  //   emit(DocumentIdCard(idcard));
  // }

  Future<void> getfrontimg() async {
    try {
      emit(FrontimgLoading());

      ImagePicker picker = ImagePicker();

      XFile? filepicker = await picker.pickImage(source: ImageSource.camera);

      if (filepicker != null) {
        File pickedfile = File(filepicker.path);
        frontimage = File(pickedfile.path);
        emit(FrontimgLoaded(pickedfile));
      }
    } catch (error) {
      emit(Frontimgerror(error.toString()));
      print(error.toString());
    }
  }

  getfrontimage() {
    if (frontimage != null) {
      emit(Documentvarificationinamgelogic(frontimage));
    } else {
      print("getfrontimage: $frontimage");
    }
  }

  Future<void> getbackimg() async {
    try {
      emit(BackimageLoading());

      ImagePicker picker = ImagePicker();

      XFile? filepicker = await picker.pickImage(source: ImageSource.camera);

      if (filepicker != null) {
        File pickedfile = File(filepicker.path);
        backtimage = File(pickedfile.path);
        emit(BackimageLoaded(pickedfile, frontimage!));
      }
    } catch (error) {
      emit(Backimageerror(error.toString()));
      print(error.toString());
    }
  }

  retakeimage() {
    emit(FrontimgLoading());
    emit(BackimageLoading());
    frontimage = null;
    backtimage = null;
  }

  documentvarifi(BuildContext context) {
    emit(DocumentvarificationLoading());
    ApiService()
        .documentvarifi(
      gcountry.toString(),
      gcard.toString(),
      frontimage,
      backtimage,
    )
        .then((value) {
      emit(DocumentvarificationLoaded(value));

      // print(value!.message);
      // print(value!.profile);
      if (value != null) {
        print(value.message);
        print(value.profile);
        if (value.statusCode == 200) {
          emit(DocumentvarificationSuccessfull("Assets/images/Tick Icon.jpg"));
          Fluttertoast.showToast(msg: "${value.message}");
          Navigator.push(context,
              MaterialPageRoute(builder: (_) => const ProFileScreen10()));
        }
      }
    });
  }

  void selectOption(RadioButtonOption option) {
    emit(DocumentCardType(option));
  }

  checkimage() {
    print(frontimage.toString());
    print(backtimage.toString());
  }

  String? gcardtype;
  // String? gcountry;
  docvarifscreenfirst(String country, String cardtype) {
    print(cardtype);
    print(country);
  }
}
