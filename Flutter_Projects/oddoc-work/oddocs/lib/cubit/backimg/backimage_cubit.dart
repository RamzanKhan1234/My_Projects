// ignore_for_file: avoid_print

import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
part 'backimage_state.dart';

class BackimageCubit extends Cubit<BackimageState> {
  BackimageCubit() : super(BackimageInitial());

  Future<void> getbackimg() async {
    try {
      emit(BackimageLoading());

      ImagePicker picker = ImagePicker();

      XFile? filepicker = await picker.pickImage(source: ImageSource.camera);

      if (filepicker != null) {
        File pickedfile = File(filepicker.path);
        emit(BackimageLoaded(pickedfile));
      }
    } catch (error) {
      emit(Backimageerror(error.toString()));
      print(error.toString());
    }
  }

  clearImage() {
    emit(BackimageInitial());
  }
}
