// ignore_for_file: unused_local_variable, avoid_print

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:oddoc/models/bookappointment.dart';
import 'package:oddoc/models/doctorlistmodel.dart';
import 'package:oddoc/network/apiservices.dart';
part 'doctorlist_state.dart';

class DoctorlistCubit extends Cubit<DoctorlistState> {
  DoctorlistCubit() : super(DoctorlistInitial());
  doctorsList() {
    emit(DoctorlistLoading());
    ApiService().doctorsList().then((value) {
      emit(DoctorlistLoaded(value!));
      String title = value.profiles![0].title.toString();
      String firstName = value.profiles![0].firstName.toString();
      String lastname = value.profiles![0].lastName.toString();
      String doctorimage = value.profiles![0].image.toString();
      String education = value.profiles![0].education.toString();
      print(firstName);
      print(lastname);
      print(doctorimage);
      print(education);
    });
  }

  String? dates;

  data(
    String? date,
  ) {
    dates = date;
    emit(Doctordate(dates));
    print(dates);
  }

  timeX(String? time) {
    time;
    // emit(Doctordate(dates));
    print(dates);
  }

  doctorsappointment(
    String doctorid,
  ) {
    emit(DoctorLoading());
    ApiService().bookappointment(doctorid, dates).then((value) {
      emit(DoctorLoaded(value));
      print("cubit is not not working $doctorid $dates");
      if (value != null) {
        print("-------------${value.message}");
        if (value.message.toString() == "Appointment created successfully") {
          Fluttertoast.showToast(msg: "Appointment created successfully");
        }
      } else {
        Fluttertoast.showToast(msg: "please fill the feild");
      }
    }).onError((error, stackTrace) {
      print(error.toString());
      emit(DoctorError(error.toString()));
    });
  }
}
