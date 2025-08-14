class SuponseredModel {
  bool? status;
  int? statusCode;
  Data? data;
  String? message;

  SuponseredModel({this.status, this.statusCode, this.data, this.message});

  SuponseredModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    statusCode = json['statusCode'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['statusCode'] = statusCode;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    data['message'] = message;
    return data;
  }
}

class Data {
  String? userPicture;
  String? username;
  String? fullName;
  String? firstName;
  Null middleName;
  Null lastName;
  String? createdAt;

  Data(
      {this.userPicture,
        this.username,
        this.fullName,
        this.firstName,
        this.middleName,
        this.lastName,
        this.createdAt});

  Data.fromJson(Map<String, dynamic> json) {
    userPicture = json['user_picture'];
    username = json['username'];
    fullName = json['full_name'];
    firstName = json['first_name'];
    middleName = json['middle_name'];
    lastName = json['last_name'];
    createdAt = json['created_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['user_picture'] = userPicture;
    data['username'] = username;
    data['full_name'] = fullName;
    data['first_name'] = firstName;
    data['middle_name'] = middleName;
    data['last_name'] = lastName;
    data['created_at'] = createdAt;
    return data;
  }
}
