// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'customcontroller_state.dart';

class CustomcontrollerCubit extends Cubit<CustomcontrollerState> {
  CustomcontrollerCubit() : super(CustomcontrollerInitial());

  TextEditingController emailc = TextEditingController();
  TextEditingController passwrodc = TextEditingController();

  void controllerCheck(String email) {
    emailc.text = email;
    emit(CustomcontrollerLoaded(emailc));
  }

  void check() {
    print(emailc.text);
  }
}
