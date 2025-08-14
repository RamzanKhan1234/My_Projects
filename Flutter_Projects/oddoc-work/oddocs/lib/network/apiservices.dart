// ignore_for_file: avoid_print

import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:oddoc/models/bookappointment.dart';
import 'package:oddoc/models/cardotpgenrate.dart';
import 'package:oddoc/models/cardselection.dart';
import 'package:oddoc/models/cardvarifyotp.dart';
import 'package:oddoc/models/doctorlistmodel.dart';
import 'package:oddoc/models/documentvarification.dart';
import 'package:oddoc/models/emailvalidate.dart';
import 'package:oddoc/models/loginmodel.dart';
import 'package:oddoc/models/profilecreation.dart';
import 'package:oddoc/models/supponsered.dart';
import 'package:oddoc/models/userregistration.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  Future<LoginModel?> userlogin(String email, String password) async {
    var response = await http.post(
        Uri.parse("http://odservices.oddial.com/api/login/process"),
        body: {
          "email": email,
          "password": password,
        });
    print(response.body);
    if (response.statusCode == 200) {
      LoginModel loginModel = LoginModel.fromJson(
        jsonDecode(response.body),
      );
      print(loginModel);
      return loginModel;
    } else if (response.statusCode == 401) {
      LoginModel loginModel = LoginModel.fromJson(
        jsonDecode(response.body),
      );
      print(loginModel);
      return loginModel;
    }
    return null;
  }

  Future<EmailCheckModel?> checkUserEmail(
    String emailcheck,
  ) async {
    // String? token;
    String token = '101|I40kBEQw65afUYa05orqNVKXdYfZ4gIcQDdgLb4Y3a2550a4';
    // SharedPreferences pref = await SharedPreferences.getInstance();
    // String? token = pref.getString('token');

    final url = Uri.parse(
        "http://odservices.oddial.com/api/verify-email?email=$emailcheck");
    final headers = {
      'Authorization': 'Bearer $token',
    };

    var response = await http.get(url, headers: headers);
    print("email");
    print(response.body);
    if (response.statusCode == 200) {
      print("email");
      print(response.body);

      EmailCheckModel? emailCheckModel = EmailCheckModel.fromJson(
        jsonDecode(response.body),
      );
      return emailCheckModel;
    }
    //  else if (response.statusCode == 404) {
    //   SuponseredModel loginModel = SuponseredModel.fromJson(
    //     jsonDecode(response.body),
    //   );
    //   print(loginModel);
    //   return loginModel;
    // }
    return null;
  }

  // Future<UserRegistrationModel?> userSignUp(
  //     String email, String password, String username) async {
  //   var response = await http.post(
  //       Uri.parse("http://odservices.oddial.com/api/register/process"),
  //       body: {
  //         "email": email,
  //         "password": password,
  //         "name": username,
  //         "username": username
  //       });
  //   print(response.statusCode);
  //   print(response.body);

  //   if (response.statusCode == 200) {
  //     UserRegistrationModel userRegistrationModel =
  //         UserRegistrationModel.fromJson(
  //       jsonDecode(response.body),
  //     );
  //     print(userRegistrationModel);
  //     return userRegistrationModel;
  //   } else if (response.statusCode == 422) {
  //     UserRegistrationModel signupModel = UserRegistrationModel.fromJson(
  //       jsonDecode(response.body),
  //     );
  //     print(signupModel);
  //     return signupModel;
  //   }
  //   return null;
  // }

  Future<UserRegistrationModel?> userSignUp(
      String email, String password, String username) async {
    var response =
        await http.post(Uri.parse("http://127.0.0.1:8000/api/register"), body: {
      "name": "ali",
      "email": "ali@gmail.com",
      "usertype": "teacher",
      "password": "12345678",
      "password_confirmation": "12345678",
    });
    print(response.statusCode);
    print(response.body);

    if (response.statusCode == 200) {
      UserRegistrationModel userRegistrationModel =
          UserRegistrationModel.fromJson(
        jsonDecode(response.body),
      );
      print(userRegistrationModel);
      return userRegistrationModel;
    } else if (response.statusCode == 422) {
      UserRegistrationModel signupModel = UserRegistrationModel.fromJson(
        jsonDecode(response.body),
      );
      print(signupModel);
      return signupModel;
    }
    return null;
  }

  Future<SuponseredModel?> suponsere(
    String suponsered,
  ) async {
    // String? token;
    // String token = '101|I40kBEQw65afUYa05orqNVKXdYfZ4gIcQDdgLb4Y3a2550a4';
    SharedPreferences pref = await SharedPreferences.getInstance();
    String? token = pref.getString('token');
    print("Suponsered token: $token");

    final url = Uri.parse(
        "http://odservices.oddial.com/api/sponsor-verify?username=$suponsered");
    final headers = {
      'Authorization': 'Bearer $token',
    };

    var response = await http.get(url, headers: headers);
    print(response.statusCode);
    print("sponsor checking");
    print(response.body);

    if (response.statusCode == 200) {
      SuponseredModel? suponseredModel = SuponseredModel.fromJson(
        jsonDecode(response.body),
      );
      // print(suponseredModel);
      return suponseredModel;
    } else if (response.statusCode == 404) {
      SuponseredModel loginModel = SuponseredModel.fromJson(
        jsonDecode(response.body),
      );
      // print(loginModel);
      return loginModel;
    }
    return null;
  }

  /// written by Adnan
  Future<dynamic> checkSponsorValidity(token, sponsored) async {
    try {
      final url = Uri.parse(
          "http://odservices.oddial.com/api/sponsor-verify?username=$sponsored");
      final headers = {
        'Authorization': 'Bearer $token',
      };

      var response = await http.get(url, headers: headers);
      print(response.statusCode);

      print("response from projects");
      print(response.body);
      switch (response.statusCode) {
        case 200:
          var res = jsonDecode(response.body); //later use
          return [true, res];
        case 401:
          return [false, 'unAuthorizedAccessError'];
        case 403:
          return [false, 'forbiddenAccessError'];
        default:
          return [false, 'serverErrorMessage'];
      }
    } catch (e) {
      return [false, []];
    }
  }

  // Future<ProfileCreationModel?> profilecreation(
  //   String suponseredname,
  //   String firstname,
  //   String middlename,
  //   String lastname,
  //   String dateofbirth,
  //   String nationality,
  //   String country,
  //   String city,
  //   String residentialaddress1,
  //   String residentialaddress2,
  //   String postaladdres,
  //   // String encode = base64.encode(utf8.encode(Image.asse));
  // ) async {
  //   SharedPreferences pref = await SharedPreferences.getInstance();
  //   // String? token = pref.getString('token');

  //   String token = "7|P2rX7149Q2i4NVu2zKt1KlPXNwU71JzYANFa7uKub9691770";
  //   var response = await http.post(
  //       Uri.parse("http://odservices.oddial.com/api/add-profile-detail"),
  //       headers: {
  //         'Authorization': 'Bearer $token',
  //       },
  //       body: {
  //         "sponser_name": suponseredname,
  //         "first_name": firstname,
  //         "middle_name": middlename,
  //         "last_name": lastname,
  //         "date_of_birth": dateofbirth,
  //         "nationality": nationality,
  //         "country": country,
  //         "city": city,
  //         "residential_address_1": residentialaddress1,
  //         "residential_address_2": residentialaddress2,
  //         "postal_code": postaladdres,
  //       });
  //   if (response.statusCode == 200) {
  //     ProfileCreationModel profileCreationModel = ProfileCreationModel.fromJson(
  //       jsonDecode(response.body),
  //     );
  //     print(profileCreationModel);
  //     return profileCreationModel;
  //   }
  //   // else if (response.statusCode == 401) {
  //   //   LoginModel loginModel = LoginModel.fromJson(
  //   //     jsonDecode(response.body),
  //   //   );
  //   //   print(profilecrea);
  //   //   return loginModel;
  //   // }
  //   return null;
  // }
  // Future<ProfileCreationModel?> profilecreation(
  //   String suponseredname,
  //   String firstname,
  //   String middlename,
  //   String lastname,
  //   String dateofbirth,
  //   String nationality,
  //   String country,
  //   String city,
  //   String residentialaddress1,
  //   String residentialaddress2,
  //   String postaladdres,
  //   File image,
  // ) async {
  //   SharedPreferences pref = await SharedPreferences.getInstance();
  //   String token = "7|P2rX7149Q2i4NVu2zKt1KlPXNwU71JzYANFa7uKub9691770";

  //   var request = http.MultipartRequest(
  //     'POST',
  //     Uri.parse(
  //       "http://odservices.oddial.com/api/add-profile-detail",
  //     ),
  //   );
  //   request.headers['Authorization'] = 'Bearer $token';

  //   request.fields.addAll({
  //     "sponser_name": suponseredname,
  //     "first_name": firstname,
  //     "middle_name": middlename,
  //     "last_name": lastname,
  //     "date_of_birth": dateofbirth,
  //     "nationality": nationality,
  //     "country": country,
  //     "city": city,
  //     "residential_address_1": residentialaddress1,
  //     "residential_address_2": residentialaddress2,
  //     "postal_code": postaladdres,
  //   });
  //   var stream = http.ByteStream(image.openRead());
  //   var length = await image.length();
  //   var multipartFile = http.MultipartFile(
  //     'user_picture',
  //     stream,
  //     length,
  //     filename: 'profile_image.jpg',
  //   );

  //   request.files.add(multipartFile);

  //   //  request.files.add(http.MultipartFile.fromBytes(
  //   //   'user_picture',
  //   //   await image.readAsBytes(),
  //   //   filename: 'profile_image.jpg',
  //   // ));
  //   var response = await request.send();

  //   if (response.statusCode == 200) {
  //     ProfileCreationModel profileCreationModel = ProfileCreationModel.fromJson(
  //       jsonDecode(await response.stream.bytesToString()),
  //     );
  //     print(profileCreationModel);
  //     return profileCreationModel;
  //   }
  //   return null;
  // }

  // String? imagepath;

  Future<ProfileCreationModel?> profilecreation(
    String firstname,
    String middlename,
    String lastname,
    String dateofbirth,
    String nationality,
    String country,
    String city,
    String residentialaddress1,
    String residentialaddress2,
    String postaladdres,
    File? image,
  ) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    String? token = pref.getString('token');
    String? suponsername = pref.getString('suponser');

    print("profilecreation token: $token");
    // String token = "130|FA3gGkJSu0L3T3B75Wm4eA2u7XQxiKJqGITKFgn41a17f6d2";
    // String url = "http://odservices.oddial.com/api/add-profile-detail"

    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse("http://odservices.oddial.com/api/add-profile-detail"),
      );
      request.headers['Authorization'] = 'Bearer $token';

      request.fields.addAll({
        "sponser_name": suponsername!,
        "first_name": firstname,
        "middle_name": middlename,
        "last_name": lastname,
        "date_of_birth": dateofbirth,
        "nationality": nationality,
        "country": country,
        "city": city,
        "residential_address_1": residentialaddress1,
        "residential_address_2": residentialaddress2,
        "postal_code": postaladdres,
      });

      // var stream = http.ByteStream(image.openRead());
      // stream.cast();
      // var length = await image.length();
      // var multipartFile = http.MultipartFile(
      //   'user_picture',
      //   stream,
      //   length,
      // );

      // request.files.add(multipartFile);
      request.files
          .add(await http.MultipartFile.fromPath('user_picture', image!.path));
      var response = await request.send();

      // print("Response Headers: ${response.headers}");

      // var response = await http.Client().send(request);

      print("response");
      print(response.statusCode);

      if (response.statusCode == 200) {
        ProfileCreationModel profileCreationModel =
            ProfileCreationModel.fromJson(
          jsonDecode(await response.stream.bytesToString()),
        );
        print(profileCreationModel);
        return profileCreationModel;
      } else {
        print("HTTP Error: ${response.statusCode}");
      }
    } catch (e) {
      print("Error: $e");
    }

    return null;
  }

  Future<DocumentVarification?> documentvarifi(
    String selectcountry,
    String gcard,
    File? frontimage,
    File? backimage,
  ) async {
    // SharedPreferences pref = await SharedPreferences.getInstance();
    // String? token = pref.getString('token');
    String token = "130|FA3gGkJSu0L3T3B75Wm4eA2u7XQxiKJqGITKFgn41a17f6d2";
    print("documentvalidation token: $token");
    // String url = "http://odservices.oddial.com/api/add-profile-detail"

    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse("http://odservices.oddial.com/api/create/document"),
      );
      request.headers['Authorization'] = 'Bearer $token';

      request.fields.addAll({
        "user_id": "",
        "type": gcard,
        "country": selectcountry,
        "is_doc_submitted": '1',
        "is_doc_verified": '1',
        "is_profile_submitted": '1',
        "is_profile_verified": '11',
      });

      request.files
          .add(await http.MultipartFile.fromPath('front', frontimage!.path));
      request.files
          .add(await http.MultipartFile.fromPath('back', backimage!.path));
      var response = await request.send();
      if (response.statusCode == 200) {
        DocumentVarification documentVarification =
            DocumentVarification.fromJson(
          jsonDecode(await response.stream.bytesToString()),
        );
        print(documentVarification);
        return documentVarification;
      } else {
        print("HTTP Error: ${response.statusCode}");
      }
    } catch (e) {
      print("Error: $e");
    }

    return null;
  }

  Future<CardSelectionModel?> cardselection(
    String cardid,
  ) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    String? token = pref.getString('token');
    String? username = pref.getString('suponser');

    // String token = "186|aAfWFvFBPbEPMw849rymWx59I8NuekZ6Wz54lvA6f9283ee7";
    print(token);

    // String token = "9|0UTvC7FDuCnKd5fFPjc9LGHBbmmHW3XGYbQ5kc0S68a985b9";
    var response = await http.post(
        Uri.parse("http://odservices.oddial.com/api/user-card-selection"),
        headers: {
          'Authorization': 'Bearer $token',
        },
        body: {
          "card_id": cardid,
          "sponser_name": username,
        });
    if (response.statusCode == 200) {
      CardSelectionModel cardSelectionModel = CardSelectionModel.fromJson(
        jsonDecode(response.body),
      );
      print(response.body);
      print(cardSelectionModel);
      return cardSelectionModel;
    } else if (response.statusCode == 400) {
      CardSelectionModel cardSelectionModel = CardSelectionModel.fromJson(
        jsonDecode(response.body),
      );
      print(response.body);
      return cardSelectionModel;
    }
    return null;
  }

  Future<CardOtpGenrate?> cardselectionotpgen(
    String cardid,
  ) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    String? token = pref.getString('token');
    String? sponsername = pref.getString('suponser');

    // print(token);
    print(sponsername);
    // String token = "186|aAfWFvFBPbEPMw849rymWx59I8NuekZ6Wz54lvA6f9283ee7";
    // print(token);

    // String token = "199|jepmmcdZICmXNzYkgFO4BMWGa3w41NjSl9QUOjMD2f5ac0aa";
    var response = await http.post(
        Uri.parse("http://odservices.oddial.com/api/user-card-purchasing-otp"),
        headers: {
          'Authorization': 'Bearer $token',
        },
        body: {
          "card_id": cardid,
          "sponser_name": sponsername,
        });
    print(response.statusCode);
    if (response.statusCode == 200) {
      CardOtpGenrate genratemodel = CardOtpGenrate.fromJson(
        jsonDecode(response.body),
      );
      print(response.body);
      print(genratemodel);
      return genratemodel;
    }
    // else if (response.statusCode == 400) {
    //   CardSelectionModel cardSelectionModel = CardSelectionModel.fromJson(
    //     jsonDecode(response.body),
    //   );
    //   print(response.body);
    //   return cardSelectionModel;
    // } else if (response.statusCode == 404) {
    //   CardSelectionModel cardSelectionModel = CardSelectionModel.fromJson(
    //     jsonDecode(response.body),
    //   );
    //   print(response.body);
    //   return cardSelectionModel;
    // }
    return null;
  }

  Future<CardVarifyOtp?> cardvarifyotp(
    String cardid,
    // String box1,
    // String box2,
    // String box3,
    // String box4,
  ) async {
    // SharedPreferences pref = await SharedPreferences.getInstance();
    // String? token = pref.getString('token');
    String token = "186|aAfWFvFBPbEPMw849rymWx59I8NuekZ6Wz54lvA6f9283ee7";
    print(token);

    // String token = "9|0UTvC7FDuCnKd5fFPjc9LGHBbmmHW3XGYbQ5kc0S68a985b9";
    var response = await http.post(
        Uri.parse(
            "http://odservices.oddial.com/api/user-card-purchasing-otp-verifying"),
        headers: {
          'Authorization': 'Bearer $token',
        },
        body: {
          "card_id": cardid,
        });
    if (response.statusCode == 404) {
      CardVarifyOtp cardVarifyOtp = CardVarifyOtp.fromJson(
        jsonDecode(response.body),
      );
      print(response.body);
      print(cardVarifyOtp);
      return cardVarifyOtp;
    }
    // else if (response.statusCode == 400) {
    //   CardSelectionModel cardSelectionModel = CardSelectionModel.fromJson(
    //     jsonDecode(response.body),
    //   );
    //   print(response.body);
    //   return cardSelectionModel;
    // } else if (response.statusCode == 404) {
    //   CardSelectionModel cardSelectionModel = CardSelectionModel.fromJson(
    //     jsonDecode(response.body),
    //   );
    //   print(response.body);
    //   return cardSelectionModel;
    // }
    return null;
  }

  Future<DoctorListModel?> doctorsList() async {
    // String? token;
    String token = '101|I40kBEQw65afUYa05orqNVKXdYfZ4gIcQDdgLb4Y3a2550a4';
    // SharedPreferences pref = await SharedPreferences.getInstance();
    // String? token = pref.getString('token');
    final url = Uri.parse("http://odservices.oddial.com/api/fetch-profile");
    final headers = {
      'Authorization': 'Bearer $token',
    };
    var response = await http.get(url, headers: headers);
    print(response.statusCode);
    if (response.statusCode == 200) {
      // print(response.body);
      DoctorListModel? doctorListModel = DoctorListModel.fromJson(
        jsonDecode(response.body),
      );
      return doctorListModel;
    }
    //  else if (response.statusCode == 404) {
    //   SuponseredModel loginModel = SuponseredModel.fromJson(
    //     jsonDecode(response.body),
    //   );
    //   print(loginModel);
    //   return loginModel;
    // }
    return null;
  }

  Future<BookAppointment?> bookappointment(
    String doctorid,
    String? date,
  ) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    String? token = pref.getString('token');
    // String token = "186|aAfWFvFBPbEPMw849rymWx59I8NuekZ6Wz54lvA6f9283ee7";
    print(token);

    // String token = "9|0UTvC7FDuCnKd5fFPjc9LGHBbmmHW3XGYbQ5kc0S68a985b9";
    var response = await http.post(
        Uri.parse("http://odservices.oddial.com/api/store-appointment"),
        headers: {
          'Authorization': 'Bearer $token',
        },
        body: {
          "doctor_id": doctorid,
          "patient_name": "wenyia",
          "appointment_date": date,
          "appointment_type": "consequatur",
          "prescription": "ad sunt porr",
          "notes": "Cum est esse culpa",
        });
    if (response.statusCode == 201) {
      BookAppointment bookAppointment = BookAppointment.fromJson(
        jsonDecode(response.body),
      );
      print(response.body);
      print(bookAppointment);
      return bookAppointment;
    }
    // else if (response.statusCode == 400) {
    //   CardSelectionModel cardSelectionModel = CardSelectionModel.fromJson(
    //     jsonDecode(response.body),
    //   );
    //   print(response.body);
    //   return cardSelectionModel;
    // } else if (response.statusCode == 404) {
    //   CardSelectionModel cardSelectionModel = CardSelectionModel.fromJson(
    //     jsonDecode(response.body),
    //   );
    //   print(response.body);
    //   return cardSelectionModel;
    // }
    return null;
  }
}



// {
//     "token": "107|9FeqJWzFTr6rjOPfFZKhaAFu7uYq8SaPg90Wh2yPea33dc68",
//     "message": "User registered successfully",
//     "message": "Email already exists.",
//     "message": "Name already exists."
// }