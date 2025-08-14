// ignore_for_file: avoid_print

import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
part 'profilepicture_state.dart';

class ProfilepictureCubit extends Cubit<ProfilepictureState> {
  ProfilepictureCubit() : super(ProfilepictureInitial());

  removeImage() {
    return null;
  }

  set setImage(File image) {
    emit(ProfilepictureLoaded(image));
  }

  Future<void> selectImageFromCamera() async {
    try {
      final ImagePicker pickers = ImagePicker();
      final pickimage = await pickers.pickImage(source: ImageSource.camera);
      if (pickimage != null) {
        File pickfile = File(pickimage.path);
        // removeImage();
        setImage = pickfile;
      } else {
        print("empty");
      }
    } catch (e) {
      emit(ProfilepictureError(e.toString()));
      print(e.toString());
    }
  }

  Future<void> selectImageFromGallery() async {
    final ImagePicker picker = ImagePicker();
    final pickimages = await picker.pickImage(source: ImageSource.gallery);
    if (pickimages != null) {
      File pickfile = File(pickimages.path);
      // removeImage();
      setImage = pickfile;
    } else {
      print("error");
    }
  }
}
