class AdminLogin {
  Admindet? admindet;

  AdminLogin({this.admindet});

  AdminLogin.fromJson(Map<String, dynamic> json) {
    admindet =
        json['admindet'] != null ? Admindet.fromJson(json['admindet']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (admindet != null) {
      data['admindet'] = admindet!.toJson();
    }
    return data;
  }
}

class Admindet {
  bool? success;
  String? token;
  String? message;

  Admindet({this.success, this.token, this.message});

  Admindet.fromJson(Map<String, dynamic> json) {
    success = json['success'];
    token = json['token'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['success'] = success;
    data['token'] = token;
    data['message'] = message;
    return data;
  }
}
