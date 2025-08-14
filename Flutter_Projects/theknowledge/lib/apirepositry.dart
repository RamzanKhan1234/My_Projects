import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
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

class ApiRepository {
  final preBaseUrl = "http://192.168.16.12:8000";
  late final baseUrl = "$preBaseUrl/api";

  Future<AdminLogin> adminLoing(String email, String password) async {
    print("hello adminloing");
    final response = await http.post(
      Uri.parse('$baseUrl/admin/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "email": email,
        "password": password,
      }),
    );

    print(response.statusCode);
    print(response.body);
    if (response.statusCode == 200 || response.statusCode == 401) {
      // print(response.statusCode);
      var res = AdminLogin.fromJson(jsonDecode(response.body));
      if (res.admindet != null) {
        print(res.admindet!.message);
      }
      // print(response.body);
      // print(" res.admindet!.message");
      return AdminLogin.fromJson(jsonDecode(response.body));
    }
    // else if (response.statusCode == 302) {
    //   print('use @gmail.com');
    //   // return AdminLogin.fromJson(jsonDecode(response.body));
    // }
    else {
      throw Exception('Failed to signup user');
    }
    // return AdminLogin.fromJson(jsonDecode(response.body));
  }

  Future<AdminViewAllUsers> adminViewAllUsersfn(String? usertype) async {
    print('hello');
    final response = await http.get(
      Uri.parse('$baseUrl/admin/view/all/users/$usertype'),
      headers: {'Content-Type': 'application/json'},
    );

    print('Status Code: ${response.statusCode}');
    print('Response Body: ${response.body}');

    if (response.statusCode == 200 || response.statusCode == 404) {
      return AdminViewAllUsers.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load subjects for class');
    }
  }

  Future<AdminViewAllTeacher> adminViewAllTeacherfn(String? usertype) async {
    print('hello');
    final response = await http.get(
      Uri.parse('$baseUrl/admin/view/all/users/$usertype'),
      headers: {'Content-Type': 'application/json'},
    );

    print('Status Code: ${response.statusCode}');
    print('Response Body: ${response.body}');

    if (response.statusCode == 200 || response.statusCode == 404) {
      return AdminViewAllTeacher.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load subjects for class');
    }
  }

  Future<AdminResetUserRegistration> adminResetUserfn(String name, String email,
      String password, String retypepassword, String userid) async {
    print('object');
    final response = await http.post(
      Uri.parse('$baseUrl/admin/reset/user/Registration/$userid'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'name': name,
        'email': email,
        'password': password,
        'password_confirmation': retypepassword,
      }),
    );
    print(response.statusCode);
    print(response.body);
    if (response.statusCode == 200 || response.statusCode == 400) {
      return AdminResetUserRegistration.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('email already in user');
    }
    // return null;
  }

  Future<AdminAddStdDet> adminAddStdDet(
    String name,
    String rollno,
    String subjects,
    String section,
    String clas,
    String city,
    String fees,
    String userid,
  ) async {
    print("hello");
    final response = await http.post(
      Uri.parse('$baseUrl/add/students'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "name": name,
        "roll_no": rollno,
        "subjects": subjects,
        "section": section,
        "class": clas,
        "city": city,
        "fees": fees,
        "user_id": userid,
      }),
    );

    print(response.statusCode);
    print(response.body);
    if (response.statusCode == 201) {
      print(response.body);
      return AdminAddStdDet.fromJson(jsonDecode(response.body));
    } else if (response.statusCode == 422) {
      return AdminAddStdDet.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to signup user');
    }
  }

  Future<Regisration> signupUser(String name, String email, String usertype,
      String password, String retypepassword) async {
    print("hello");
    final response = await http.post(
      Uri.parse('$baseUrl/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "name": name,
        "email": email,
        "usertype": usertype,
        "password": password,
        "password_confirmation": retypepassword,
      }),
    );

    print(response.statusCode);
    if (response.statusCode == 201) {
      print(response.body);
      return Regisration.fromJson(jsonDecode(response.body));
    } else if (response.statusCode == 422) {
      return Regisration.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to signup user');
    }
  }

  Future<AdminResgisterUserM> adminRegistrationUserfn(String name, String email,
      String usertype, String password, String retypepassword) async {
    print("hello");
    final response = await http.post(
      Uri.parse('$baseUrl/register/by/admin'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "name": name,
        "email": email,
        "usertype": usertype,
        "password": password,
        "password_confirmation": retypepassword,
      }),
    );

    print(response.statusCode);
    if (response.statusCode == 201) {
      print(response.body);
      return AdminResgisterUserM.fromJson(jsonDecode(response.body));
    } else if (response.statusCode == 422) {
      return AdminResgisterUserM.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to signup user');
    }
  }

  Future<LoginModel> loginUser(String email, String password) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/login'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "email": email,
        "password": password,
      }),
    );
    print(response.statusCode);
    print('hello');
    print(response.body);

    if (response.statusCode == 200) {
      return LoginModel.fromJson(jsonDecode(response.body));
    } else if (response.statusCode == 401) {
      return LoginModel.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to login user');
    }
  }

  Future<AdminAddTeacherDetM> sendTeacherData({
    required String age,
    required String teacherid,
    required String address,
    required String cnicNo,
    required String salary,
    required String userId,
    XFile? imageOne,
    XFile? imageTwo,
    File? pdfFile,
  }) async {
    try {
      // Prepare the multipart request
      var request = http.MultipartRequest(
        'POST',
        Uri.parse("$baseUrl/admin/add/techers/det"),
      );

      // Add text fields
      request.fields['age'] = age;
      request.fields['teacherid'] = teacherid;
      request.fields['address'] = address;
      request.fields['cnic_no'] = cnicNo;
      request.fields['salary'] = salary;
      request.fields['user_id'] = userId;

      // Attach images if provided
      if (imageOne != null) {
        request.files
            .add(await http.MultipartFile.fromPath('image_one', imageOne.path));
      }

      if (imageTwo != null) {
        request.files
            .add(await http.MultipartFile.fromPath('image_two', imageTwo.path));
      }

      // Attach the PDF file if provided
      if (pdfFile != null) {
        request.files
            .add(await http.MultipartFile.fromPath('pdf_file', pdfFile.path));
      }

      // Send the request and await the response
      http.StreamedResponse response = await request.send();

      // Parse the response body
      String responseData = await response.stream.bytesToString();

      // Check for successful status codes
      if (response.statusCode == 200 || response.statusCode == 201) {
        print(response.statusCode);
        print(responseData);
        return AdminAddTeacherDetM.fromJson(jsonDecode(responseData));
      } else {
        throw Exception('Failed with status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Error: $e');
      throw Exception('An error occurred: $e');
    }
  }

  Future<AdminUpdateTeacherDetM> adminUpdateTeacherDetMfn({
    String? id,
    String? age,
    String? teacherid,
    String? address,
    String? cnicno,
    String? salary,
    String? userId,
    XFile? imageOne,
    XFile? imageTwo,
    File? pdfFile,
  }) async {
    try {
      // Construct the URL with query parameters
      var uri = Uri.parse("$baseUrl/admin/update/teacher/det/$id").replace(
        queryParameters: {
          'age': age,
          'teacherid': teacherid,
          'address': address,
          'cnic_no': cnicno,
          'salary': salary,
          'user_id': userId,
        },
      );

      // Prepare the multipart request
      var request = http.MultipartRequest('PUT', uri);

      // Attach images if provided
      if (imageOne != null) {
        request.files.add(
          await http.MultipartFile.fromPath('image_one', imageOne.path),
        );
      }

      if (imageTwo != null) {
        request.files.add(
          await http.MultipartFile.fromPath('image_two', imageTwo.path),
        );
      }

      // Attach the PDF file if provided
      if (pdfFile != null) {
        request.files.add(
          await http.MultipartFile.fromPath('pdf_file', pdfFile.path),
        );
      }

      // Send the request and await the response
      http.StreamedResponse response = await request.send();

      // Parse the response body
      String responseData = await response.stream.bytesToString();

      if (response.statusCode == 200 || response.statusCode == 201) {
        print(response.statusCode);
        print(responseData);
        return AdminUpdateTeacherDetM.fromJson(jsonDecode(responseData));
      } else {
        throw Exception('Failed with status code: ${response.statusCode}');
      }
    } catch (e) {
      print('Error: $e');
      throw Exception('An error occurred: $e');
    }
  }

  Future<List<AdminViewTeacherDetM>> adminViewTeacherDetfn() async {
    print('Viewteacherdetfn');

    final response = await http.get(
        Uri.parse('$baseUrl/admin/view/all/teacher'),
        headers: {'Content-Type': 'application/json'});

    print(response.statusCode);
    print(response.body);

    if (response.statusCode == 200) {
      List<dynamic> jsonList = jsonDecode(response.body);
      List<AdminViewTeacherDetM> teacherlist =
          jsonList.map((json) => AdminViewTeacherDetM.fromJson(json)).toList();
      return teacherlist;
      // return AdminViewTeacherDetM.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Network Issue');
    }
  }

  Future<AdminDeleteTeacherDetM> adminDelelteTeacherDetM(String id) async {
    print('adminDelelteTeacherDetMobject');

    final response =
        await http.delete(Uri.parse('$baseUrl/admin/delete/teacher/det/$id'));

    print(response.statusCode);
    print(response.body);

    if (response.statusCode == 200 || response.statusCode == 404) {
      return AdminDeleteTeacherDetM.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('network error');
    }
  }

  Future<AdminAddSubjectM> adminAddSubjectfn(
      String? clas, String subject) async {
    final response = await http.post(
      Uri.parse('$baseUrl/subject/list/assigned'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        "class": clas,
        "subjects": subject,
      }),
    );
    print(response.statusCode);
    print('hello');
    print(response.body);

    if (response.statusCode == 200) {
      return AdminAddSubjectM.fromJson(jsonDecode(response.body));
    } else if (response.statusCode == 401) {
      return AdminAddSubjectM.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to add subject');
    }
  }

  Future<AdminViewSubjectM> adminViewSubjectfn(String clas) async {
    print('adminViewSubjectfn');

    final response = await http.get(
        Uri.parse('$baseUrl/listsubject/search/class/$clas'),
        headers: {'Content-Type': 'application/json'});

    print(response.statusCode);
    print(response.body);

    if (response.statusCode == 200 || response.statusCode == 404) {
      return AdminViewSubjectM.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Network Issue');
    }
  }

  Future<List<AdminAssigneTeachSubM>> adminAssigneTeachSubfn(
      String? teacherName,
      String? teacherId,
      List<String>? clas,
      List<String>? sub) async {
    List<AdminAssigneTeachSubM> results = [];

    if (clas == null || sub == null || clas.length != sub.length) {
      throw Exception(
          "Class and Subject lists must be non-null and of the same length.");
    }

    for (int i = 0; i < sub.length; i++) {
      final response = await http.post(
        Uri.parse('$baseUrl/admin/assigend/teacher/subject'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "teachername": teacherName,
          "teacherid": teacherId,
          "class": clas[i],
          "subject": sub[i],
        }),
      );

      print('Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 401) {
        results.add(AdminAssigneTeachSubM.fromJson(jsonDecode(response.body)));
      } else {
        print(
            'Failed to add subject for class ${clas[i]} and subject ${sub[i]}');
      }
    }

    return results;
  }

  Future<AdminViewAssigneTeacherSub> adminViewAssigneTeacherSubfn(
      String teacherid) async {
    print('adminViewAssigneTeacherSubfn');
    final response = await http.get(
        Uri.parse('$baseUrl/admin/view/teacher/subject/$teacherid'),
        headers: {'Content-Type': 'application/json'});

    // print(response.body);
    // print(response.statusCode);

    if (response.statusCode == 200 || response.statusCode == 404) {
      return AdminViewAssigneTeacherSub.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('do not get the data form Admin View Assinge Subject');
    }
  }

  Future<AdminDeleteAssingeSubTeach> adminDeleteAssigneTeachSubfn(
      String id) async {
    print('adminDeleteAssigneTeachSub');

    final response = await http.delete(
        Uri.parse('$baseUrl/admin/delete/assigne/subject/$id'),
        headers: {'Content-Type': 'application/json'});

    print(response.body);
    print(response.statusCode);

    if (response.statusCode == 200 || response.statusCode == 404) {
      return AdminDeleteAssingeSubTeach.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Network error');
    }
  }

  Future<GetSubjectByClass> getSubjectByClass(String className) async {
    print('hello');
    final response = await http.get(
      Uri.parse('$baseUrl/listsubject/search/class/$className'),
      headers: {'Content-Type': 'application/json'},
    );

    print('Status Code: ${response.statusCode}');
    print('Response Body: ${response.body}');

    if (response.statusCode == 200 || response.statusCode == 404) {
      return GetSubjectByClass.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load subjects for class $className');
    }
  }

  // Future<void> assignedsubteach() async {
  //   print('Assigning subject to teacher');

  //   for (int i = 0; i < 7; i++) {
  //     // Loop runs 7 times
  //     print('Iteration: $i');
  //     final response = await http.post(
  //       Uri.parse('http://10.0.2.2:8000/api/assigend/subject/teacher'),
  //       headers: {'Content-Type': 'application/json'},
  //       body: jsonEncode({
  //         'teachername': 'Ami',
  //         'teacherid': 'e-11223',
  //         'class': 'class2',
  //         'subject': 'English'
  //       }),
  //     );

  //     print('Status Code: ${response.statusCode}');
  //     print('Response Body: ${response.body}');
  //   }

  //   // Moved return statement outside the loop
  //   return;
  // }

  // List<String> totalsub = ['English', 'Urdu', 'Mathe', 'Physics', 'Chemistor'];
  // List<String> totalcls = ['class1', 'class2', 'class1', 'class2', 'class1'];

  Future<AssignedSub?> assignedsubteach(
      List<String> sub, List<String> cls) async {
    for (int i = 0; i < sub.length; i++) {
      String insub = sub[i];
      String incls = cls[i];
      // String cls = totalcls[i];
      // String sub = totalsub[i];

      final response = await http.post(
        Uri.parse('$baseUrl/assigend/subject/teacher'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'teachername': 'pk',
          'teacherid': 'e-11223',
          'class': incls,
          'subject': insub
        }),
      );
      print(response.statusCode);
      print(response.body);
    }
    return null;
  }

  Future<TeacherViewSub?> teacherViewSub() async {
    final response = await http.get(Uri.parse("$baseUrl/assignedsubjects/pk"),
        headers: {'Content-Type': 'application/json'});

    print(response.statusCode);
    print(response.body);

    if (response.statusCode == 200 || response.statusCode == 404) {
      return TeacherViewSub.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("This is not working");
    }
  }

  Future<StdListByClassAndSub> stdlistbyclassandsub() async {
    final response = await http.get(
        Uri.parse("$baseUrl/subjects/class/class2/subject/english"),
        headers: {'Content-Type': 'application/json'});
    print(response.body);
    print(response.statusCode);

    if (response.statusCode == 200 || response.statusCode == 404) {
      return StdListByClassAndSub.fromJson(jsonDecode(response.body));
    } else {
      throw Exception("programe to war gaya");
    }
  }

  Future<StoreAttendance?> storeAttendance(
    List<String> stdname,
    List<String> rollno,
    List<String> subject,
    List<String> clas,
    List<String> attendacne,
    List<String> stdid,
  ) async {
    for (int i = 0; i < stdname.length; i++) {
      final response = await http.post(Uri.parse('$baseUrl/add/attendance'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({
            'std_name': stdname[i],
            'roll_no': rollno[i],
            'subject': subject[i],
            'class': clas[i],
            'attendance': attendacne[i],
            'std_id': stdid[i]
          }));
      print(response.statusCode);
      print(response.body);
    }
    return null;
    // print(response.body);
    // if (response.statusCode == 200) {
    //   return StoreAttendance.fromJson(jsonDecode(response.body));
    // } else {
    //   throw Exception('store attendacne is not working');
    // }

    // return StoreAttendance();
  }
}
