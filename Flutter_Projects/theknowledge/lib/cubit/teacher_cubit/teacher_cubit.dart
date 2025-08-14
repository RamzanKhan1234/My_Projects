import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:theknowledge/apirepositry.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';

class TeacherCubit extends Cubit<ApiState> {
  final ApiRepository apiRepository;
  TeacherCubit(this.apiRepository) : super(ApiState());

  Future<void> teacherViewSub() async {
    emit(
      state.copyWith(isLoadingTeacherViewSub: true, errorTeacherViewSub: null),
    );
    try {
      final teacherviewsub = await apiRepository.teacherViewSub();
      emit(
        state.copyWith(
            isLoadingTeacherViewSub: false, teacherViewSub: teacherviewsub),
      );
    } catch (error) {
      emit(
        state.copyWith(
          isLoadingTeacherViewSub: false,
          errorTeacherViewSub: error.toString(),
        ),
      );
    }
  }

  Future<void> stdListByClassAndSub(String teacher, String subject) async {
    emit(state.copyWith(
        isLoadingStdListByClassAndSub: true, stdListByClassAndSub: null));

    try {
      final stdListByClassAndSub = await apiRepository.stdlistbyclassandsub();
      emit(state.copyWith(
          isLoadingStdListByClassAndSub: false,
          stdListByClassAndSub: stdListByClassAndSub));
    } catch (e) {
      emit(state.copyWith(
          isLoadingStdListByClassAndSub: false,
          erorrStdListByClassAndSub: e.toString()));
    }
  }

  void updateAttendanceStatus(
      // String studentId,
      // String status,
      String stdname,
      String stdsub,
      String rollno,
      String stdclas,
      String stdid,
      String attence) {
    // final updatestatus = Map<String, String>.from(state.attendancestatus);
    // updatestatus[studentId] = status;
    // emit(state.copyWith(attendancestatus: updatestatus));
    // print(state.attendancestatus);

    // String attence;

    // attence = state.attendancestatus.toString();

    List<String> selectstdname = List.from(state.stdnameatt ?? []);
    List<String> selectsub = List.from(state.stdsubjectatt ?? []);
    List<String> selectrollno = List.from(state.stdrollatt ?? []);
    List<String> selectclass = List.from(state.stdclassatt ?? []);
    List<String> selectid = List.from(state.stdidatt ?? []);
    List<String> selectattence = List.from(state.stdattendacneatt ?? []);

    int existingid = selectid.indexOf(stdid);

    if (existingid != -1 && selectattence[existingid] == attence) {
      print('1 just for vaification purpose ${selectattence[existingid]}');
      selectstdname.removeAt(existingid);
      selectsub.removeAt(existingid);
      selectrollno.removeAt(existingid);
      selectclass.removeAt(existingid);
      selectid.removeAt(existingid);
      selectattence.removeAt(existingid);
    } else {
      if (existingid != -1) {
        print('2 just for vaification purpose ${selectattence[existingid]}');

        selectstdname.removeAt(existingid);
        selectsub.removeAt(existingid);
        selectrollno.removeAt(existingid);
        selectclass.removeAt(existingid);
        selectid.removeAt(existingid);
        selectattence.removeAt(existingid);
      }
      if (attence.isNotEmpty) {
        // print('just for vaification purpose ${selectattence[existingid]}');

        selectstdname.add(stdname);
        selectsub.add(stdsub);
        selectrollno.add(rollno);
        selectclass.add(stdclas);
        selectid.add(stdid);
        selectattence.add(attence);
      }
    }

    // if (attence.contains('present') &&
    //     attence.contains('absent') &&
    //     attence.contains('leave') &&
    //     selectid.contains(stdid)) {
    //   selectstdname.remove(stdname);
    //   selectsub.remove(stdsub);
    //   selectrollno.remove(rollno);
    //   selectclass.remove(stdclas);
    //   selectid.remove(stdid);
    //   selectattence.remove(attence);
    // } else {
    //   selectstdname.add(stdname);
    //   selectsub.add(stdsub);
    //   selectrollno.add(rollno);
    //   selectclass.add(stdclas);
    //   selectid.add(stdid);
    //   selectattence.add(attence);
    // }

    emit(state.copyWith(
      stdnameatt: selectstdname,
      stdsubjectatt: selectsub,
      stdrollatt: selectrollno,
      stdclassatt: selectclass,
      stdidatt: selectid,
      stdattendacneatt: selectattence,
    ));

    print(state.stdnameatt);
    print(state.stdsubjectatt);
    print(state.stdrollatt);
    print(state.stdclassatt);
    print(state.stdidatt);
    print(state.stdattendacneatt);
  }

  // void storeIndexStdAtt() {}

  // Future<void>
  Future<void> storeStdAttendance(
    List<String> stdname,
    List<String> rollno,
    List<String> subject,
    List<String> clas,
    List<String> attence,
    List<String> stdid,
  ) async {
    emit(state.copyWith(
        isLoadingStoreAttendance: true, errorStoreAttendance: null));
    try {
      final storeAttendance = await apiRepository.storeAttendance(
          stdname, rollno, subject, clas, attence, stdid);
      emit(state.copyWith(
          isLoadingStoreAttendance: false, storeAttendance: storeAttendance));
    } catch (e) {
      emit(state.copyWith(
          isLoadingStoreAttendance: false, errorStoreAttendance: e.toString()));
    }
  }
}


// void updateAttendanceStatus(
//     String stdname,
//     String stdsub,
//     String rollno,
//     String stdclas,
//     String stdid,
//     String attence) {

//   List<String> selectstdname = List.from(state.stdnameatt ?? []);
//   List<String> selectsub = List.from(state.stdsubjectatt ?? []);
//   List<String> selectrollno = List.from(state.stdrollatt ?? []);
//   List<String> selectclass = List.from(state.stdclassatt ?? []);
//   List<String> selectid = List.from(state.stdidatt ?? []);
//   List<String> selectattence = List.from(state.stdattendacneatt ?? []);

//   int existingIndex = selectid.indexOf(stdid);

//   if (existingIndex != -1) {
//     // Update the existing entry's attendance status
//     selectattence[existingIndex] = attence;
//   } else {
//     // If the student ID does not exist, add a new entry
//     selectstdname.add(stdname);
//     selectsub.add(stdsub);
//     selectrollno.add(rollno);
//     selectclass.add(stdclas);
//     selectid.add(stdid);
//     selectattence.add(attence);
//   }

//   emit(state.copyWith(
//     stdnameatt: selectstdname,
//     stdsubjectatt: selectsub,
//     stdrollatt: selectrollno,
//     stdclassatt: selectclass,
//     stdidatt: selectid,
//     stdattendacneatt: selectattence,
//   ));

//   print(state.stdnameatt);
//   print(state.stdsubjectatt);
//   print(state.stdrollatt);
//   print(state.stdclassatt);
//   print(state.stdidatt);
//   print(state.stdattendacneatt);
// }