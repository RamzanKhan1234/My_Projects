import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:theknowledge/apimodel/adminuser/adminviewusermodel.dart';
import 'package:theknowledge/apirepositry.dart';
import 'package:theknowledge/cubit/auth_cubit/auth_state.dart';
import 'package:pdf/widgets.dart' as pw;
import '../../apimodel/adminteacher/adminteacherdet/adminviewteachm.dart';

class AuthCubit extends Cubit<ApiState> {
  final ApiRepository repository;
  AuthCubit(this.repository) : super(ApiState());

  Future<void>? adminLoing(
    String email,
    String password,
  ) async {
    emit(state.copyWith(
        isLoadingAdminLogin: true,
        navigationFlags: {...state.navigationFlags, 'addstudent': true}));
    try {
      final data = await repository.adminLoing(email, password);
      // print(data);
      emit(
        state.copyWith(isLoadingAdminLogin: false, adminLoginData: data),
      );
      print(state.adminLoginData!.admindet!.message);
      // print(state.signupData!.message.toString());
      // print(state.signupData!.user!.email);
    } catch (error) {
      emit(
        state.copyWith(
          isLoadingAdminLogin: false,
          errorAdminLogin: error.toString(),
        ),
      );
    }
  }

  Future<void>? adminRegisterUser(String name, String email, String usertype,
      String password, String retypepassword) async {
    emit(state.copyWith(isLoadingAdminResgisterUser: true, navigationFlags: {
      ...state.navigationFlags,
      'adminregisteruser': true
    }));
    try {
      final data = await repository.adminRegistrationUserfn(
          name, email, usertype, password, retypepassword);
      emit(state.copyWith(
          isLoadingAdminResgisterUser: false, adminRegisterUser: data));
      // print(state.signupData!.message.toString());
      // print(state.signupData!.user!.email);
    } catch (error) {
      emit(state.copyWith(
          isLoadingAdminResgisterUser: false,
          errorAdminRegisterUser: error.toString()));
    }
  }

  Future<void> adminAddNewStdDet(
      String name,
      String rollno,
      String subjects,
      String section,
      String clas,
      String city,
      String fees,
      String userid) async {
    emit(state.copyWith(
        isLoadingAdminAddStdDet: true,
        navigationFlags: {...state.navigationFlags, 'addstudent': true}));
    try {
      final data = await repository.adminAddStdDet(
          name, rollno, subjects, section, clas, city, fees, userid);
      emit(
          state.copyWith(isLoadingAdminAddStdDet: false, adminAddStdDet: data));
    } catch (e) {
      emit(state.copyWith(
          isLoadingAdminAddStdDet: false, errorAdminAddStdDet: e.toString()));
    }
  }

  Future<void> adminViewAllTeachcubit(String? usertype) async {
    emit(state.copyWith(
        isLoadingAdminViewAllTeach: true,
        adminViewAllTeach: null,
        navigationFlags: {
          ...state.navigationFlags,
          'teacher': true,
        }));
    try {
      // String? usertype;
      var data = await repository.adminViewAllTeacherfn(usertype);
      emit(state.copyWith(
          isLoadingAdminViewAllTeach: false, adminViewAllTeach: data));
    } catch (e) {
      emit(state.copyWith(
          isLoadingAdminViewAllTeach: false,
          errorAdminViewAllTeach: e.toString()));
    }
  }

  Future<void> adminViewAllUserscubit(String? usertype) async {
    emit(state.copyWith(
        isLoadingAdminViewAllStd: true,
        navigationFlags: {...state.navigationFlags, 'student': true}));
    try {
      // String? usertype;
      var data = await repository.adminViewAllUsersfn(usertype);
      emit(state.copyWith(
          isLoadingAdminViewAllStd: false, adminViewAllStd: data));
    } catch (e) {
      emit(state.copyWith(
          isLoadingAdminViewAllStd: false, errorAdminViewAllStd: e.toString()));
    }
  }

  Future<void> frontCnicImg() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.camera);

    if (image != null) {
      // Emit the selected image directly
      emit(state.copyWith(
          frontcnic: image)); // Ensure you have selectimg in your state
    }
  }

  Future<void> backCnicImg() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.camera);

    if (image != null) {
      // Emit the selected image directly
      emit(state.copyWith(
          backCnic: image)); // Ensure you have selectimg in your state
    }
  }

  Future<void> selectMultiImage() async {
    final ImagePicker picker = ImagePicker();
    final List<XFile> images = await picker.pickMultiImage();
    // .addAll(images);
    emit(
      state.copyWith(teacherDoc: images),
    );
  }

  Future<void> convertImagesToPdf() async {
    try {
      final pdf = pw.Document();
      final totalImages = state.teacherDoc!.length;

      for (int i = 0; i < totalImages; i++) {
        final imageFile = File(state.teacherDoc![i].path);
        final imageData = imageFile.readAsBytesSync();
        final pdfImage = pw.MemoryImage(imageData);

        pdf.addPage(
          pw.Page(
            build: (pw.Context context) {
              return pw.Center(
                child: pw.Image(pdfImage),
              );
            },
          ),
        );
      }

      // Save the PDF file to the device's local storage
      final outputFile = File('/storage/emulated/0/Download/ramza.pdf');
      await outputFile.writeAsBytes(await pdf.save());

      // Emit the state with the saved PDF file
      emit(state.copyWith(docConvert: outputFile, teacherDoc: []));

      print('PDF file saved at: ${outputFile.path}');
    } catch (e) {
      // Handle errors and emit the error state
      emit(state.copyWith(validationerror: e.toString()));
      print('Error while converting images to PDF: $e');
    }
  }

  Future<void> adminAddTeacherDet(
    String age,
    String teacherid,
    String address,
    String cnic,
    String salary,
    XFile? imageOne,
    XFile? imageTwo,
    File? pdfFile,
    String userId,
  ) async {
    emit(state.copyWith(
        isLoadingAdminAddTeacherDet: true, adminAddTeacherDetM: null));
    try {
      var data = await repository.sendTeacherData(
        age: age,
        teacherid: teacherid,
        address: address,
        cnicNo: cnic,
        salary: salary,
        imageOne: imageOne,
        imageTwo: imageTwo,
        pdfFile: pdfFile,
        userId: userId,
      );
      emit(state.copyWith(
          isLoadingAdminAddTeacherDet: false, adminAddTeacherDetM: data));
    } catch (e) {
      emit(state.copyWith(
          isLoadingAdminAddTeacherDet: true,
          errorAdminAddTeacherDet: e.toString()));
    }
  }

  Future<void> adminViewTeacherDetCubit() async {
    print('adminViewTEacherDetCubit');
    emit(state.copyWith(
        isLoadingAdminViewTeacherDet: true, adminViewTeacherDetM: null));
    try {
      final data = await repository.adminViewTeacherDetfn();
      emit(state.copyWith(
          isLoadingAdminViewTeacherDet: false, adminViewTeacherDetM: data));
    } catch (e) {
      emit(state.copyWith(
          isLoadingAdminViewTeacherDet: false,
          errorAdminViewTeacherDetM: e.toString()));
    }
  }

  Future<void> adminDeleteTeacherDetM(String? id) async {
    print('adminDeleteTeacherDetMobject');

    emit(state.copyWith(
        isLoadingAdminDeleteTeacherDet: true, adminDeleteTeacherDetM: null));

    try {
      final data = await repository.adminDelelteTeacherDetM(id!);

      emit(state.copyWith(
          isLoadingAdminDeleteTeacherDet: false, adminDeleteTeacherDetM: data));
    } catch (e) {
      emit(state.copyWith(
          isLoadingAdminDeleteTeacherDet: false,
          errorAdminDeleteTeacherDet: e.toString()));
    }
  }

  Future<void> adminUpudateTeacherDetM(
    String id,
    String age,
    String teacherid,
    String address,
    String cnicno,
    String salary,
    String userId,
    XFile imageOne,
    XFile imageTwo,
    File pdfFile,
  ) async {
    print("adminUpudateTeacherDetM");

    emit(state.copyWith(
        isLoadingAdminUpdateTeacherDet: true, adminUpdateTeacherDetM: null));
    try {
      final data = await repository.adminUpdateTeacherDetMfn(
          id: id,
          age: age,
          teacherid: teacherid,
          address: address,
          cnicno: cnicno,
          salary: salary,
          userId: userId,
          imageOne: imageOne,
          imageTwo: imageTwo,
          pdfFile: pdfFile);

      emit(state.copyWith(
          isLoadingAdminUpdateTeacherDet: false, adminUpdateTeacherDetM: data));
    } catch (e) {
      emit(state.copyWith(
          isLoadingAdminUpdateTeacherDet: false,
          errorAdminUpdateTeacherDet: e.toString()));
    }
  }

  Future<void> adminAddSubjectCubit(String? clas, String? subject) async {
    print('Admin Add Subject Cubit');
    emit(
        state.copyWith(isLoadingAdminAddSubject: true, adminAddSubjectM: null));
    try {
      final data = await repository.adminAddSubjectfn('$clas', '$subject');
      emit(state.copyWith(
          isLoadingAdminAddSubject: false, adminAddSubjectM: data));
    } catch (e) {
      emit(state.copyWith(
          isLoadingAdminAddSubject: false,
          errorAdminAddSujbectM: e.toString()));
    }
  }

  Future<void> adminViewSubjectCubit(String? clas) async {
    print('Admin View Subject Cubit');
    emit(state.copyWith(
        isLoadingAdminViewSubject: true, adminViewSubjectM: null));
    try {
      final data = await repository.adminViewSubjectfn('$clas');
      emit(state.copyWith(
          isLoadingAdminViewSubject: false, adminViewSubjectM: data));
    } catch (e) {
      emit(state.copyWith(
          isLoadingAdminViewSubject: false,
          errorAdminViewSubjectM: e.toString()));
    }
  }

  void clearNavigationFlag(String screenKey) {
    final updatedFlags = {...state.navigationFlags, screenKey: false};
    emit(state.copyWith(navigationFlags: updatedFlags));
  }

  void navigationvalidation(String screenval, String navval) {
    emit(state.copyWith(
        validationerror: screenval,
        navigationFlags: {...state.navigationFlags, navval: true}));
  }

  Future<void> emptyTeacherCibit() async {
    emit(state.copyWith(adminViewAllTeach: AdminViewAllTeacher(userlist: [])));
    // emit(state.copyWith(adminViewAllStd: AdminViewAllUsers(userlist: [])));
    // emit(state.copyWith(adminViewAllTeach: []));
  }

  Future<void> emptyUserCibit() async {
    emit(state.copyWith(adminViewAllStd: AdminViewAllUsers(userlist: [])));
  }

  Future<void> adminResetUserRegistrationCubit(String? name, String? email,
      String? password, String? retypepassword, String userid) async {
    emit(state.copyWith(
        isLoadingAdminResetUserReg: true, adminResetUserRegistration: null));
    try {
      final data = await repository.adminResetUserfn(
          name!, email!, password!, retypepassword!, userid);
      emit(state.copyWith(
          isLoadingAdminResetUserReg: false, adminResetUserRegistration: data));
    } catch (e) {
      emit(state.copyWith(
          isLoadingAdminResetUserReg: false,
          errorAdminResetUserReg: e.toString()));
    }
  }

  Future<void>? signupUser(String name, String email, String usertype,
      String password, String retypepassword) async {
    emit(state.copyWith(isLoadingSignup: true, errorSignup: null));
    try {
      final data = await repository.signupUser(
          name, email, usertype, password, retypepassword);
      emit(state.copyWith(isLoadingSignup: false, signupData: data));
      // print(state.signupData!.message.toString());
      // print(state.signupData!.user!.email);
    } catch (error) {
      emit(state.copyWith(
          isLoadingSignup: false, errorSignup: error.toString()));
    }
  }

  Future<void>? userLogin(String email, String password) async {
    emit(state.copyWith(isLoadingLogin: true, errorLogin: null));
    try {
      final data1 = await repository.loginUser(email, password);
      emit(state.copyWith(isLoadingLogin: false, loginData: data1));
      print(state.loginData!.message);
    } catch (e) {
      emit(state.copyWith(isLoadingLogin: false, errorSignup: e.toString()));
    }
  }

  Future<void>? getSubjectByClass(String classes) async {
    // final data = await repository.getSubjectByClass();
    emit(state.copyWith(isLoadingSubject: true, suberror: null));
    try {
      final data = await repository.getSubjectByClass(classes);
      emit(state.copyWith(isLoadingSubject: false, getSubjecByClass: data));
      print(data.subjects);
    } catch (e) {
      emit(state.copyWith(isLoadingSubject: false, suberror: e.toString()));
    }
  }

  void toggleSubject(String clss, String subject) {
    print('this is toggled function ${clss + subject}');
    // String both = '${clss} : ${subject}';
    String cls = clss;
    String sub = subject;

    List<String> newSelectedClass = List.from(state.selectedClass ?? []);
    List<String> newSelectedSubjects = List.from(state.selectsubject ?? []);
    if (newSelectedClass.contains(cls) && newSelectedSubjects.contains(sub)) {
      newSelectedClass.remove(cls);
      newSelectedSubjects.remove(sub);
    } else {
      newSelectedClass.add(cls);
      newSelectedSubjects.add(sub);
    }
    emit(
      state.copyWith(
          selectedClass: newSelectedClass, selectsubject: newSelectedSubjects),
    );
  }

  // void listAssignteacherclsandsubmt(String? clas, String? sub) {
  //   String key = "${clas}_$sub";

  //   List<String>? assignKeys = List.from(state.assignKeys ?? []);
  //   Map<String, String>? assignClassSubjectMap =
  //       Map.from(state.assignClassSubjectMap ?? {});
  //   if (assignKeys.contains(key)) {
  //     assignKeys.remove(key);
  //     assignClassSubjectMap.remove(key);
  //   } else {
  //     assignKeys.add(key);
  //     assignClassSubjectMap[key] = key;
  //   }

  //   print(assignClassSubjectMap);
  //   print(assignKeys);
  //   emit(
  //     state.copyWith(
  //         assignKeys: assignKeys, assignClassSubjectMap: assignClassSubjectMap),
  //   );
  // }

  void listAssignteacherclsandsubmt(String? clas, String? sub) {
    List<String> assignteachcls = List.from(state.assignteachercls ?? []);
    List<String> assignteachsub = List.from(state.assignteachersub ?? []);

    // Find if this exact class-subject pair already exists
    int existingIndex = -1;
    for (int i = 0; i < assignteachcls.length; i++) {
      if (assignteachcls[i] == clas && assignteachsub[i] == sub) {
        existingIndex = i;
        break;
      }
    }

    if (existingIndex != -1) {
      // If the exact pair exists, remove it
      assignteachcls.removeAt(existingIndex);
      assignteachsub.removeAt(existingIndex);
    } else {
      // Otherwise, add the new class-subject pair
      assignteachcls.add(clas!);
      assignteachsub.add(sub!);
    }

    print(assignteachcls);
    print(assignteachsub);
    emit(
      state.copyWith(
          assignteachercls: assignteachcls, assignteachersub: assignteachsub),
    );
  }

  bool _isSelected(List<String>? assignteachcls, List<String>? assignteachsub,
      String? clas, String? sub) {
    if (assignteachcls == null || assignteachsub == null) return false;

    for (int i = 0; i < assignteachcls.length; i++) {
      if (assignteachcls[i] == clas && assignteachsub[i] == sub) {
        return true;
      }
    }
    return false;
  }

  Future<void> adminAssignTeacherClsAndSubCubit(List<String>? clas,
      List<String>? sub, String? name, String? teacherId) async {
    emit(state.copyWith(
        isLoadingAdminAssigneteachersub: true, adminAssigneTeachSubM: null));
    try {
      var data =
          await repository.adminAssigneTeachSubfn(name, teacherId, clas, sub);
      emit(state.copyWith(
        isLoadingAdminAssigneteachersub: false,
        adminAssigneTeachSubM: data,
        successmsg: 'Data sent successfully',
        assignteachercls: [],
        assignteachersub: [],
      ));

      print(state.successmsg);
    } catch (e) {
      emit(state.copyWith(
          isLoadingAdminAssigneteachersub: false,
          errorAdminAssigneTeacherSub: e.toString()));
    }
  }

  void sltclsaignteachsub(String index) {
    // indexs == state.selectclsassignteachersub;
    if (index == state.selectclsassignteachersub) {
      emit(state.copyWith(selectclsassignteachersub: ''));
    } else {
      emit(state.copyWith(selectclsassignteachersub: index));
    }
    print(state.selectclsassignteachersub);
  }

  Future<void> adminViewAssigneTeachSubCubit(String teacherid) async {
    print('adminViewAssigneTeachSubCubit');
    emit(state.copyWith(
        isLoadingAdminViewAssigneTeachSub: true,
        adminViewAssigneTeachSubM: null));
    try {
      final data = await repository.adminViewAssigneTeacherSubfn(teacherid);
      print(data);
      emit(state.copyWith(
          isLoadingAdminViewAssigneTeachSub: false,
          adminViewAssigneTeachSubM: data));
    } catch (e) {
      emit(state.copyWith(
          isLoadingAdminViewAssigneTeachSub: false,
          errorAdminViewAssigneTeachSub: e.toString()));
    }
  }

  Future<void> adminDeleteAssingeTeachSubCubit(String id) async {
    print('adminDeleteAssingeTeachSubCubit');
    emit(state.copyWith(
        isLoadingAdminDeleteAssigneTeachSub: true,
        adminAssigneTeachSubM: null));
    try {
      final data = await repository.adminDeleteAssigneTeachSubfn(id);
      emit(state.copyWith(
        isLoadingAdminDeleteAssigneTeachSub: false,
        adminDeleteAssigneTeachSubM: data,
      ));
    } catch (e) {
      emit(state.copyWith(
          isLoadingAdminDeleteAssigneTeachSub: false,
          errorAdminDeleteAssigneTeachSub: e.toString()));
    }
  }

  void adminDeleteAssigneTeachSubClear() {
    emit(state.copyWith(adminDeleteAssigneTeachSubM: null));
  }

  // void selectClass(String cls) {
  //   emit(state.copyWith(selectedClass: cls));
  // }

  // void deselectClass() {
  //   emit(state.copyWith(selectedClass: null));
  // }

  Future<void> assignedSubT(List<String> cls, List<String> sub) async {
    emit(state.copyWith(isLoadingAssignedsub: true, assignedSub: null));
    try {
      final data = await repository.assignedsubteach(sub, cls);
      emit(state.copyWith(isLoadingAssignedsub: false, assignedSub: data));
    } catch (e) {
      emit(state.copyWith(assignedsuberror: e.toString()));
    }
  }
}
