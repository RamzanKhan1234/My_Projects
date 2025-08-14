class ProfileCreationModel {
  bool? status;
  int? statusCode;
  String? message;
  Profile? profile;

  ProfileCreationModel(
      {this.status, this.statusCode, this.message, this.profile});

  ProfileCreationModel.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    statusCode = json['statusCode'];
    message = json['message'];
    profile =
    json['profile'] != null ? Profile.fromJson(json['profile']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['status'] = status;
    data['statusCode'] = statusCode;
    data['message'] = message;
    if (profile != null) {
      data['profile'] = profile!.toJson();
    }
    return data;
  }
}

class Profile {
  int? id;
  String? userId;
  String? sponserName;
  String? userName;
  String? firstName;
  String? middleName;
  String? lastName;
  String? userPicture;
  String? dateOfBirth;
  String? nationality;
  String? country;
  String? city;
  String? residentialAddress1;
  String? residentialAddress2;
  String? postalCode;
  String? createdAt;
  String? updatedAt;

  Profile(
      {this.id,
        this.userId,
        this.sponserName,
        this.userName,
        this.firstName,
        this.middleName,
        this.lastName,
        this.userPicture,
        this.dateOfBirth,
        this.nationality,
        this.country,
        this.city,
        this.residentialAddress1,
        this.residentialAddress2,
        this.postalCode,
        this.createdAt,
        this.updatedAt});

  Profile.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'].toString();
    sponserName = json['sponser_name'];
    userName = json['user_name'];
    firstName = json['first_name'];
    middleName = json['middle_name'];
    lastName = json['last_name'];
    userPicture = json['user_picture'];
    dateOfBirth = json['date_of_birth'];
    nationality = json['nationality'];
    country = json['country'];
    city = json['city'];
    residentialAddress1 = json['residential_address_1'];
    residentialAddress2 = json['residential_address_2'];
    postalCode = json['postal_code'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['sponser_name'] = sponserName;
    data['user_name'] = userName;
    data['first_name'] = firstName;
    data['middle_name'] = middleName;
    data['last_name'] = lastName;
    data['user_picture'] = userPicture;
    data['date_of_birth'] = dateOfBirth;
    data['nationality'] = nationality;
    data['country'] = country;
    data['city'] = city;
    data['residential_address_1'] = residentialAddress1;
    data['residential_address_2'] = residentialAddress2;
    data['postal_code'] = postalCode;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
