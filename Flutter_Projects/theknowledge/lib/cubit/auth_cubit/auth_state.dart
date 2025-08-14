import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:theknowledge/apimodel/adminstudent/adminaddstddet.dart';
import 'package:theknowledge/apimodel/adminmodel/adminloginmodel.dart';
import 'package:theknowledge/apimodel/adminsubject/adminaddsubjectm.dart';
import 'package:theknowledge/apimodel/adminsubject/adminviewsubjectm.dart';
import 'package:theknowledge/apimodel/adminteacher/adminteacherdet/adminaddteacherdetm.dart';
import 'package:theknowledge/apimodel/adminteacher/adminteacherdet/admindeleteteacherdetm.dart';
import 'package:theknowledge/apimodel/adminteacher/adminteacherdet/adminupdateteacherdetm.dart';
import 'package:theknowledge/apimodel/adminteacher/adminteacherdet/adminviewteacherdetm.dart';
import 'package:theknowledge/apimodel/adminteacher/adminteacherdet/adminviewteachm.dart';
import 'package:theknowledge/apimodel/adminteacher/adminteachersub/adminassingesubteachm.dart';
import 'package:theknowledge/apimodel/adminteacher/adminteachersub/admindeleteassigneteachsubm.dart';
import 'package:theknowledge/apimodel/adminteacher/adminteachersub/adminviewassingeteachsubm.dart';
import 'package:theknowledge/apimodel/adminuser/adminregisteruserm.dart';
import 'package:theknowledge/apimodel/adminuser/adminresetuserregm.dart';
import 'package:theknowledge/apimodel/adminuser/adminviewusermodel.dart';
import 'package:theknowledge/apimodel/assigedsubtech.dart';
import 'package:theknowledge/apimodel/getsubjectbyclass.dart';
import 'package:theknowledge/apimodel/loginmodel.dart';
import 'package:theknowledge/apimodel/singupmodel.dart';
import 'package:theknowledge/apimodel/stdlistbyclassandsub.dart';
import 'package:theknowledge/apimodel/teacherattendance.dart';
import 'package:theknowledge/apimodel/teacherviewsub.dart';

class ApiState {
  final bool isLoadingAdminLogin;
  final bool isLoadingSignup;
  final bool isLoadingLogin;
  final bool isLoadingSubject;
  final bool isLoadingAssignedsub;
  final bool isLoadingTeacherViewSub;
  final bool isLoadingStdListByClassAndSub;
  final bool isLoadingStoreAttendance;
  final bool isLoadingAdminAddStdDet;
  final bool isLoadingAdminViewAllStd;
  final bool isLoadingAdminViewAllTeach;
  final bool isLoadingAdminResetUserReg;
  final bool isLoadingAdminResgisterUser;
  final bool isLoadingFrontCnic;
  final bool isLoadingBackCnic;
  final bool isLoadingAdminAddTeacherDet;
  final bool isLoadingAdminViewTeacherDet;
  final bool isLoadingAdminDeleteTeacherDet;
  final bool isLoadingAdminUpdateTeacherDet;
  final bool isLoadingAdminAddSubject;
  final bool isLoadingAdminViewSubject;
  final bool isLoadingAdminAssigneteachersub;
  final bool isLoadingAdminViewAssigneTeachSub;
  final bool isLoadingAdminDeleteAssigneTeachSub;
  final AdminLogin? adminLoginData;
  final Regisration? signupData;
  final LoginModel? loginData;
  final GetSubjectByClass? getSubjectByClass;
  final AssignedSub? assignedSub;
  final TeacherViewSub? teacherViewSub;
  final StdListByClassAndSub? stdListByClassAndSub;
  final StoreAttendance? storeAttendance;
  final AdminAddStdDet? adminAddStdDet;
  final AdminViewAllUsers? adminViewAllStd;
  final AdminViewAllTeacher? adminViewAllTeach;
  final AdminResetUserRegistration? adminResetUserRegistration;
  final AdminResgisterUserM? adminRegisterUser;
  final AdminAddTeacherDetM? adminAddTeacherDetM;
  final List<AdminViewTeacherDetM>? adminViewTeacherDetM;
  final AdminDeleteTeacherDetM? adminDeleteTeacherDetM;
  final AdminUpdateTeacherDetM? adminUpdateTeacherDetM;
  final AdminAddSubjectM? adminAddSubjectM;
  final AdminViewSubjectM? adminViewSubjectM;
  final List<AdminAssigneTeachSubM>? adminAssigneTeachSubM;
  final AdminViewAssigneTeacherSub? adminViewAssigneTeachSubM;
  final AdminDeleteAssingeSubTeach? adminDeleteAssigneTeachSubM;
  final XFile? frontcnic;
  final XFile? backCnic;
  final List<XFile>? teacherDoc;
  final File? docConvert;
  final Map<String, bool> navigationFlags;
  final String? validationerror;
  final String? errorAdminLogin;
  final String? errorSignup;
  final String? errorLogin;
  final String? suberror;
  final String? errorTeacherViewSub;
  final String? erorrStdListByClassAndSub;
  final String? assignedsuberror;
  final String? errorStoreAttendance;
  final String? errorAdminAddStdDet;
  final String? errorAdminViewAllStd;
  final String? errorAdminViewAllTeach;
  final String? errorAdminResetUserReg;
  final String? errorAdminRegisterUser;
  final String? errorFrontCnic;
  final String? errorBackCnic;
  final String? errorAdminAddTeacherDet;
  final String? errorAdminViewTeacherDetM;
  final String? errorAdminDeleteTeacherDet;
  final String? errorAdminUpdateTeacherDet;
  final String? errorAdminAddSujbectM;
  final String? errorAdminViewSubjectM;
  final String? errorAdminAssigneTeacherSub;
  final String? errorAdminViewAssigneTeachSub;
  final String? errorAdminDeleteAssigneTeachSub;
  final List<String>? subjects;
  final List<String>? selectsubject;
  final List<String>? selectedClass;
  final Map<String, String?> attendancestatus;
  final List<String>? stdnameatt;
  final List<String>? stdrollatt;
  final List<String>? stdsubjectatt;
  final List<String>? stdclassatt;
  final List<String>? stdattendacneatt;
  final List<String>? stdidatt;
  final List<String>? assignteachercls;
  final List<String>? assignteachersub;
  final String? selectclsassignteachersub;
  final Map<String, String?> assignClassSubjectMap;
  final List<String>? assignKeys;
  final String? successmsg;

  ApiState({
    this.isLoadingAdminLogin = false,
    this.isLoadingSignup = false,
    this.isLoadingLogin = false,
    this.isLoadingSubject = false,
    this.isLoadingAssignedsub = false,
    this.isLoadingTeacherViewSub = false,
    this.isLoadingStdListByClassAndSub = false,
    this.isLoadingStoreAttendance = false,
    this.isLoadingAdminAddStdDet = false,
    this.isLoadingAdminViewAllStd = false,
    this.isLoadingAdminViewAllTeach = false,
    this.isLoadingAdminResetUserReg = false,
    this.isLoadingAdminResgisterUser = false,
    this.isLoadingAdminAddTeacherDet = false,
    this.isLoadingAdminViewTeacherDet = false,
    this.isLoadingAdminDeleteTeacherDet = false,
    this.isLoadingAdminUpdateTeacherDet = false,
    this.isLoadingFrontCnic = false,
    this.isLoadingBackCnic = false,
    this.isLoadingAdminAddSubject = false,
    this.isLoadingAdminViewSubject = false,
    this.isLoadingAdminAssigneteachersub = false,
    this.isLoadingAdminViewAssigneTeachSub = false,
    this.isLoadingAdminDeleteAssigneTeachSub = false,
    this.adminLoginData,
    this.signupData,
    this.loginData,
    this.getSubjectByClass,
    this.assignedSub,
    this.teacherViewSub,
    this.stdListByClassAndSub,
    this.storeAttendance,
    this.adminAddStdDet,
    this.validationerror,
    this.adminViewAllStd,
    this.adminViewAllTeach,
    this.adminResetUserRegistration,
    this.adminRegisterUser,
    this.adminAddTeacherDetM,
    this.adminViewTeacherDetM,
    this.adminDeleteTeacherDetM,
    this.adminUpdateTeacherDetM,
    this.adminAddSubjectM,
    this.adminViewSubjectM,
    this.adminAssigneTeachSubM,
    this.adminViewAssigneTeachSubM,
    this.adminDeleteAssigneTeachSubM,
    this.frontcnic,
    this.backCnic,
    this.teacherDoc,
    this.docConvert,
    this.navigationFlags = const {},
    this.errorAdminLogin,
    this.errorSignup,
    this.errorLogin,
    this.suberror,
    this.errorTeacherViewSub,
    this.erorrStdListByClassAndSub,
    this.errorStoreAttendance,
    this.errorAdminAddStdDet,
    this.errorAdminViewAllStd,
    this.errorAdminViewAllTeach,
    this.errorAdminResetUserReg,
    this.errorAdminRegisterUser,
    this.errorAdminAddTeacherDet,
    this.errorAdminViewTeacherDetM,
    this.errorAdminDeleteTeacherDet,
    this.errorAdminUpdateTeacherDet,
    this.errorAdminAddSujbectM,
    this.errorAdminViewSubjectM,
    this.errorAdminAssigneTeacherSub,
    this.errorAdminViewAssigneTeachSub,
    this.errorAdminDeleteAssigneTeachSub,
    this.errorFrontCnic,
    this.errorBackCnic,
    this.subjects,
    this.selectsubject = const [],
    this.selectedClass,
    this.assignedsuberror,
    this.attendancestatus = const {},
    this.stdnameatt,
    this.stdrollatt,
    this.stdsubjectatt,
    this.stdclassatt,
    this.stdattendacneatt,
    this.stdidatt,
    this.assignteachercls,
    this.assignteachersub,
    this.selectclsassignteachersub,
    this.assignClassSubjectMap = const {},
    this.assignKeys,
    this.successmsg,
  });

  ApiState copyWith({
    bool? isLoadingAdminLogin,
    bool? isLoadingSignup,
    bool? isLoadingLogin,
    bool? isLoadingSubject,
    bool? isLoadingAssignedsub,
    bool? isLoadingTeacherViewSub,
    bool? isLoadingStdListByClassAndSub,
    bool? isLoadingStoreAttendance,
    bool? isLoadingAdminAddStdDet,
    bool? isLoadingAdminViewAllStd,
    bool? isLoadingAdminViewAllTeach,
    bool? isLoadingAdminResetUserReg,
    bool? isLoadingAdminResgisterUser,
    bool? isLoadingAdminAddTeacherDet,
    bool? isLoadingAdminViewTeacherDet,
    bool? isLoadingAdminDeleteTeacherDet,
    bool? isLoadingAdminUpdateTeacherDet,
    bool? isLoadingFrontCnic,
    bool? isLoadingBackCnic,
    bool? isLoadingAdminAddSubject,
    bool? isLoadingAdminViewSubject,
    bool? isLoadingAdminAssigneteachersub,
    bool? isLoadingAdminViewAssigneTeachSub,
    bool? isLoadingAdminDeleteAssigneTeachSub,
    AdminLogin? adminLoginData,
    Regisration? signupData,
    LoginModel? loginData,
    GetSubjectByClass? getSubjecByClass,
    AssignedSub? assignedSub,
    TeacherViewSub? teacherViewSub,
    StdListByClassAndSub? stdListByClassAndSub,
    StoreAttendance? storeAttendance,
    AdminAddStdDet? adminAddStdDet,
    AdminViewAllUsers? adminViewAllStd,
    AdminViewAllTeacher? adminViewAllTeach,
    AdminResetUserRegistration? adminResetUserRegistration,
    AdminResgisterUserM? adminRegisterUser,
    AdminAddTeacherDetM? adminAddTeacherDetM,
    List<AdminViewTeacherDetM>? adminViewTeacherDetM,
    AdminDeleteTeacherDetM? adminDeleteTeacherDetM,
    AdminUpdateTeacherDetM? adminUpdateTeacherDetM,
    AdminAddSubjectM? adminAddSubjectM,
    AdminViewSubjectM? adminViewSubjectM,
    List<AdminAssigneTeachSubM>? adminAssigneTeachSubM,
    AdminViewAssigneTeacherSub? adminViewAssigneTeachSubM,
    AdminDeleteAssingeSubTeach? adminDeleteAssigneTeachSubM,
    XFile? frontcnic,
    XFile? backCnic,
    List<XFile>? teacherDoc,
    File? docConvert,
    Map<String, bool>? navigationFlags,
    String? errorAdminLogin,
    String? errorSignup,
    String? errorLogin,
    String? suberror,
    String? assignedsuberror,
    String? errorTeacherViewSub,
    String? erorrStdListByClassAndSub,
    String? errorStoreAttendance,
    String? validationerror,
    String? errorAdminAddStdDet,
    String? errorAdminViewAllStd,
    String? errorAdminViewAllTeach,
    String? errorAdminResetUserReg,
    String? errorAdminRegisterUser,
    String? errorAdminAddTeacherDet,
    String? errorAdminViewTeacherDetM,
    String? errorAdminDeleteTeacherDet,
    String? errorAdminAddSujbectM,
    String? errorFrontCnic,
    String? errorAdminViewSubjectM,
    String? errorAdminAssigneTeacherSub,
    String? errorAdminViewAssigneTeachSub,
    String? errorAdminDeleteAssigneTeachSub,
    String? errorAdminUpdateTeacherDet,
    List<String>? subjects,
    List<String>? selectsubject,
    List<String>? selectedClass,
    Map<String, String?>? attendancestatus,
    List<String>? stdnameatt,
    List<String>? stdrollatt,
    List<String>? stdsubjectatt,
    List<String>? stdclassatt,
    List<String>? stdattendacneatt,
    List<String>? stdidatt,
    List<String>? assignteachercls,
    List<String>? assignteachersub,
    String? selectclsassignteachersub,
    Map<String, String?>? assignClassSubjectMap,
    List<String>? assignKeys,
    String? successmsg,
  }) {
    return ApiState(
      isLoadingAdminLogin: isLoadingAdminLogin ?? this.isLoadingAdminLogin,
      isLoadingSignup: isLoadingSignup ?? this.isLoadingSignup,
      isLoadingLogin: isLoadingLogin ?? this.isLoadingLogin,
      isLoadingSubject: isLoadingLogin ?? this.isLoadingSubject,
      isLoadingAssignedsub: isLoadingAssignedsub ?? this.isLoadingAssignedsub,
      isLoadingTeacherViewSub:
          isLoadingTeacherViewSub ?? this.isLoadingTeacherViewSub,
      isLoadingStdListByClassAndSub:
          isLoadingStdListByClassAndSub ?? this.isLoadingStdListByClassAndSub,
      isLoadingStoreAttendance:
          isLoadingStoreAttendance ?? this.isLoadingStoreAttendance,
      isLoadingAdminAddStdDet:
          isLoadingAdminAddStdDet ?? this.isLoadingAdminAddStdDet,
      isLoadingAdminViewAllStd:
          isLoadingAdminViewAllStd ?? this.isLoadingAdminViewAllStd,
      isLoadingAdminViewAllTeach:
          isLoadingAdminViewAllTeach ?? this.isLoadingAdminViewAllTeach,
      isLoadingAdminResetUserReg:
          isLoadingAdminResetUserReg ?? this.isLoadingAdminResetUserReg,
      isLoadingAdminResgisterUser:
          isLoadingAdminResgisterUser ?? this.isLoadingAdminResgisterUser,
      isLoadingAdminAddTeacherDet:
          isLoadingAdminAddTeacherDet ?? this.isLoadingAdminAddTeacherDet,
      isLoadingAdminViewTeacherDet:
          isLoadingAdminViewTeacherDet ?? this.isLoadingAdminViewTeacherDet,
      isLoadingAdminDeleteTeacherDet:
          isLoadingAdminDeleteTeacherDet ?? this.isLoadingAdminDeleteTeacherDet,
      isLoadingAdminUpdateTeacherDet:
          isLoadingAdminUpdateTeacherDet ?? this.isLoadingAdminUpdateTeacherDet,
      isLoadingAdminAddSubject:
          isLoadingAdminAddSubject ?? this.isLoadingAdminAddSubject,
      isLoadingAdminViewSubject:
          isLoadingAdminViewSubject ?? this.isLoadingAdminViewSubject,
      isLoadingFrontCnic: isLoadingFrontCnic ?? this.isLoadingFrontCnic,
      isLoadingAdminAssigneteachersub: isLoadingAdminAssigneteachersub ??
          this.isLoadingAdminAssigneteachersub,
      isLoadingAdminViewAssigneTeachSub: isLoadingAdminAssigneteachersub ??
          this.isLoadingAdminAssigneteachersub,
      isLoadingAdminDeleteAssigneTeachSub:
          isLoadingAdminDeleteAssigneTeachSub ??
              this.isLoadingAdminDeleteAssigneTeachSub,
      adminLoginData: adminLoginData ?? this.adminLoginData,
      signupData: signupData ?? this.signupData,
      loginData: loginData ?? this.loginData,
      getSubjectByClass: getSubjecByClass ?? getSubjectByClass,
      assignedSub: assignedSub ?? assignedSub,
      teacherViewSub: teacherViewSub ?? teacherViewSub,
      stdListByClassAndSub: stdListByClassAndSub ?? this.stdListByClassAndSub,
      storeAttendance: storeAttendance ?? this.storeAttendance,
      adminAddStdDet: adminAddStdDet ?? this.adminAddStdDet,
      adminViewAllStd: adminViewAllStd ?? this.adminViewAllStd,
      adminViewAllTeach: adminViewAllTeach ?? this.adminViewAllTeach,
      adminResetUserRegistration:
          adminResetUserRegistration ?? this.adminResetUserRegistration,
      adminRegisterUser: adminRegisterUser ?? this.adminRegisterUser,
      adminAddTeacherDetM: adminAddTeacherDetM ?? this.adminAddTeacherDetM,
      adminViewTeacherDetM: adminViewTeacherDetM ?? this.adminViewTeacherDetM,
      adminDeleteTeacherDetM:
          adminDeleteTeacherDetM ?? this.adminDeleteTeacherDetM,
      adminUpdateTeacherDetM:
          adminUpdateTeacherDetM ?? this.adminUpdateTeacherDetM,
      adminAddSubjectM: adminAddSubjectM ?? this.adminAddSubjectM,
      adminViewSubjectM: adminViewSubjectM ?? this.adminViewSubjectM,
      adminAssigneTeachSubM:
          adminAssigneTeachSubM ?? this.adminAssigneTeachSubM,
      adminViewAssigneTeachSubM:
          adminViewAssigneTeachSubM ?? this.adminViewAssigneTeachSubM,
      adminDeleteAssigneTeachSubM:
          adminDeleteAssigneTeachSubM ?? this.adminDeleteAssigneTeachSubM,
      frontcnic: frontcnic ?? this.frontcnic,
      backCnic: backCnic ?? this.backCnic,
      teacherDoc: teacherDoc ?? this.teacherDoc,
      docConvert: docConvert ?? this.docConvert,
      navigationFlags: navigationFlags ?? this.navigationFlags,
      validationerror: validationerror ?? this.validationerror,
      errorAdminLogin: errorAdminLogin ?? this.errorAdminLogin,
      errorSignup: errorSignup ?? this.errorSignup,
      errorLogin: errorLogin ?? this.errorLogin,
      suberror: suberror ?? this.suberror,
      errorTeacherViewSub: errorTeacherViewSub ?? this.errorTeacherViewSub,
      erorrStdListByClassAndSub:
          errorTeacherViewSub ?? this.erorrStdListByClassAndSub,
      errorStoreAttendance: errorStoreAttendance ?? this.errorStoreAttendance,
      errorAdminAddStdDet: errorAdminAddStdDet ?? this.errorAdminAddStdDet,
      errorAdminViewAllStd: errorAdminViewAllStd ?? this.errorAdminViewAllStd,
      errorAdminViewAllTeach:
          errorAdminViewAllTeach ?? this.errorAdminViewAllTeach,
      errorAdminResetUserReg:
          errorAdminResetUserReg ?? this.errorAdminResetUserReg,
      errorAdminAddTeacherDet:
          errorAdminAddTeacherDet ?? this.errorAdminAddTeacherDet,
      errorAdminViewTeacherDetM:
          errorAdminViewTeacherDetM ?? this.errorAdminViewTeacherDetM,
      errorAdminDeleteTeacherDet:
          errorAdminDeleteTeacherDet ?? this.errorAdminDeleteTeacherDet,
      errorAdminUpdateTeacherDet:
          errorAdminUpdateTeacherDet ?? this.errorAdminUpdateTeacherDet,
      errorAdminAddSujbectM:
          errorAdminAddSujbectM ?? this.errorAdminAddSujbectM,
      errorAdminViewSubjectM:
          errorAdminViewSubjectM ?? this.errorAdminViewSubjectM,
      errorAdminAssigneTeacherSub:
          errorAdminAssigneTeacherSub ?? this.errorAdminAssigneTeacherSub,
      errorAdminViewAssigneTeachSub:
          errorAdminViewAssigneTeachSub ?? this.errorAdminViewAssigneTeachSub,
      errorFrontCnic: errorFrontCnic ?? this.errorFrontCnic,
      errorAdminDeleteAssigneTeachSub: errorAdminDeleteAssigneTeachSub ??
          this.errorAdminDeleteAssigneTeachSub,
      subjects: subjects ?? this.subjects,
      selectsubject: selectsubject ?? this.selectsubject,
      selectedClass: selectedClass ?? this.selectedClass,
      assignedsuberror: assignedsuberror ?? this.assignedsuberror,
      attendancestatus: attendancestatus ?? this.attendancestatus,
      stdnameatt: stdnameatt ?? this.stdnameatt,
      stdrollatt: stdrollatt ?? this.stdrollatt,
      stdsubjectatt: stdsubjectatt ?? this.stdsubjectatt,
      stdclassatt: stdclassatt ?? this.stdclassatt,
      stdattendacneatt: stdattendacneatt ?? this.stdattendacneatt,
      stdidatt: stdidatt ?? this.stdidatt,
      assignteachercls: assignteachercls ?? this.assignteachercls,
      assignteachersub: assignteachersub ?? this.assignteachersub,
      selectclsassignteachersub:
          selectclsassignteachersub ?? this.selectclsassignteachersub,
      assignClassSubjectMap:
          assignClassSubjectMap ?? this.assignClassSubjectMap,
      assignKeys: assignKeys ?? this.assignKeys,
      successmsg: successmsg ?? this.successmsg,
    );
  }
}
