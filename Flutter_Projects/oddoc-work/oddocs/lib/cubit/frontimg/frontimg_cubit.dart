// ignore_for_file: avoid_print

import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

part 'frontimg_state.dart';

class FrontimgCubit extends Cubit<FrontimgState> {
  FrontimgCubit() : super(FrontimgInitial());

  Future<void> getfrontimg() async {
    try {
      emit(FrontimgLoading());

      ImagePicker picker = ImagePicker();

      XFile? filepicker = await picker.pickImage(source: ImageSource.camera);

      if (filepicker != null) {
        File pickedfile = File(filepicker.path);
        emit(FrontimgLoaded(pickedfile));
      }
    } catch (error) {
      emit(Frontimgerror(error.toString()));
      print(error.toString());
    }
  }

  clearImage() {
    emit(FrontimgInitial());
  }
}
