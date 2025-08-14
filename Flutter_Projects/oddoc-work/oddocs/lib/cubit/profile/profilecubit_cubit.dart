// ignore_for_file: avoid_print

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
// import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'package:oddoc/models/profilecreation.dart';
import 'package:oddoc/network/apiservices.dart';
import 'package:oddoc/screens/DocVarification/docvarificationi.dart';
import 'package:oddoc/screens/Profilecreation/profilecreationII.dart';
import 'package:oddoc/screens/Profilecreation/profilecreationIII.dart';
import 'package:oddoc/screens/Profilecreation/profilecreationIV.dart';
import 'package:oddoc/screens/Profilecreation/profilecreationv.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'profilecubit_state.dart';

class ProfilecubitCubit extends Cubit<ProfilecubitState> {
  ProfilecubitCubit() : super(ProfilecubitInitial());

  String? gfirstname;
  String? gmiddlename;
  String? glastname;
  String? gcountryname;
  String? gdate;
  String? gcurrentcountry;
  String? gcity;
  String? gresidentialaddressfirst;
  String? gresidentialsddresssecond;
  String? gpostal;
  File? gimagefile;

  // userProfileI(String suponserd, BuildContext context) {
  //   print(suponserd);
  //   if (suponserd.isEmpty) {
  //     emit(ProfilecubitError("Please fill all the fields"));
  //     Fluttertoast.showToast(msg: "Please fill all the fields");
  //   } else {
  //     emit(ProfilecubitLoading());
  //     Navigator.push(
  //       context,
  //       MaterialPageRoute(builder: (_) => const ProfileScreen1Pont1()),
  //     );
  //     emit(ProfilecubitLoaded());
  //     // Fluttertoast.showToast(msg: "Go to next page");
  //   }
  // if (suponserd.isEmpty) {
  //   emit(
  //     Profilecubitformvalidate("please fill the feilds"),
  //   );
  //   Fluttertoast.showToast(msg: "plesae all the feilds");
  // } else {
  //   Navigator.push(
  //       context, MaterialPageRoute(builder: (_) => ProfileScreen1Pont1()));
  //   Fluttertoast.showToast(msg: "Go to nextpage");
  // }
  // }

  // userProfileII(String verifysuponserd, BuildContext context) {
  //   print(verifysuponserd);
  //   if (verifysuponserd.isEmpty) {
  //     emit(ProfilecubitError("Please fill all the fields"));
  //     Fluttertoast.showToast(msg: "Please fill all the fields");
  //   } else {
  //     emit(ProfilecubitLoading());
  //     Navigator.push(
  //       context,
  //       MaterialPageRoute(builder: (_) => const ProfileScreen1Point2()),
  //     );
  //     emit(ProfilecubitLoaded());
  //     // Fluttertoast.showToast(msg: "Go to next page");
  //   }

  //   // if (verifysuponserd.isEmpty) {
  //   //   emit(
  //   //     Profilecubitformvalidate("please fill the feilds"),
  //   //   );
  //   //   Fluttertoast.showToast(msg: "plesae all the feilds");
  //   // } else {
  //   //   Navigator.push(
  //   //       context, MaterialPageRoute(builder: (_) => ProfileScreen1Point2()));
  //   //   Fluttertoast.showToast(msg: "Go to nextpage");
  //   // }
  // }

  // Future? userProfileIII(String imagepath, BuildContext context) async {
  //   emit(ProfilecubitLoadingiv());
  //   ImagePicker pickimage = ImagePicker();
  //   XFile? pickfile = await pickimage.pickImage(source: ImageSource.camera);

  //   if (pickfile != null) {
  //     File filepath = File(pickfile.path);
  //     emit(ProfilecubitLoadediv(filepath));
  //   }
  // }

  userPofilev(String firstname, String middlename, String lastname,
      BuildContext context) {
    if (firstname.isEmpty || middlename.isEmpty || lastname.isEmpty) {
      // emit(
      //   Profilecubitformvalidate("please fill the feilds"),
      // );
      Fluttertoast.showToast(msg: "plesae all the feilds");
    } else {
      gfirstname = firstname;
      gmiddlename = middlename;
      glastname = lastname;
      Navigator.push(
          context, MaterialPageRoute(builder: (_) => const ProFileScreen3()));
      Fluttertoast.showToast(msg: "Go to nextpage");
    }
  }

  userProfilevi(String countryname, BuildContext context) {
    print(countryname);
    if (countryname.isEmpty) {
      // emit(
      //   Profilecubitformvalidate("please fill the feilds"),
      // );
      Fluttertoast.showToast(msg: "Please Select Country Name");
    } else {
      gcountryname = countryname;
      Navigator.push(
          context, MaterialPageRoute(builder: (_) => const ProFileScreen4()));
      Fluttertoast.showToast(msg: "Go to nextpage");
    }
  }

  userProfilevii(String selectdate, BuildContext context) {
    print(selectdate);
    if (selectdate.isEmpty) {
      // emit(
      //   Profilecubitformvalidate("please fill the feilds"),
      // );
      Fluttertoast.showToast(msg: "plesae all the feilds");
    } else {
      gdate = selectdate;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const ProFileScreen5(),
        ),
      );
      Fluttertoast.showToast(msg: "Go to nextpage");
    }
  }

  userProfileviii(String selectcountry, String city, String address1,
      String address2, String postaladdress, BuildContext context) {
    if (selectcountry.isEmpty ||
        city.isEmpty ||
        address1.isEmpty ||
        address2.isEmpty ||
        postaladdress.isEmpty) {
      // emit(
      //   Profilecubitformvalidate("please fill the feilds"),
      // );
      Fluttertoast.showToast(msg: "plesae all the feilds");
    } else {
      gcurrentcountry = selectcountry;
      gcity = city;
      gresidentialaddressfirst = address1;
      gresidentialsddresssecond = address2;
      gpostal = postaladdress;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const ProFileScreen9(),
        ),
      );
      Fluttertoast.showToast(msg: "Go to nextpage");
    }
  }

  Future<void> profileregistrion(BuildContext context) async {
    emit(ProfilecubitLoading());
    ApiService()
        .profilecreation(
      gfirstname.toString(),
      gmiddlename.toString(),
      glastname.toString(),
      gdate.toString(),
      gcountryname.toString(),
      gcurrentcountry.toString(),
      gcity.toString(),
      gresidentialaddressfirst.toString(),
      gresidentialsddresssecond.toString(),
      gpostal.toString(),
      gimagefile,
    )
        .then((value) {
      emit(ProfilecubitLoaded(value));
      if (value != null) {
        print(value.profile.toString());
        print(value.message.toString());
        if (value.statusCode == 200) {
          Fluttertoast.showToast(msg: "go to next screen");
          emit(Profilecubitsubmited(SizedBox(
            height: 0.2,
            width: double.infinity,
            child: Image.asset(
              "Assets/images/Tick Icon.jpg",
              fit: BoxFit.fill,
            ),
          )));
          Navigator.push(context,
              MaterialPageRoute(builder: (_) => const ProFileScreen6()));
        }
      } else {
        Fluttertoast.showToast(msg: "error in this code");
      }
    });
  }

  submitimage() {
    emit(Profilecubitsubmited(Image.asset(
      "Assets/images/Tick Icon.jpg",
      fit: BoxFit.fill,
    )));
  }

  checktoken() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    String? checktoken = pref.getString('token');
    print(checktoken);
  }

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

      gimagefile = File(pickimage!.path);
      print("image file here :$gimagefile");
      File pickfile = File(pickimage.path);
      // removeImage();
      setImage = pickfile;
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
      gimagefile = File(pickimages.path);
      // removeImage();
      setImage = pickfile;
    } else {
      print("error");
    }
  }

  check() {
    print(gfirstname);
    print(gmiddlename);
    print(glastname);
    print(gcountryname);
    print(gdate);
    print(gcurrentcountry);
    print(gcity);
    print(gresidentialaddressfirst);
    print(gresidentialsddresssecond);
    print(gpostal);
    // print(imagefile.toString());
  }
}
