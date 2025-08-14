class DocumentVarification {
  Profile? profile;
  bool? status;
  int? statusCode;
  String? message;

  DocumentVarification(
      {this.profile, this.status, this.statusCode, this.message});

  DocumentVarification.fromJson(Map<String, dynamic> json) {
    profile =
    json['profile'] != null ? Profile.fromJson(json['profile']) : null;
    status = json['status'];
    statusCode = json['statusCode'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (profile != null) {
      data['profile'] = profile!.toJson();
    }
    data['status'] = status;
    data['statusCode'] = statusCode;
    data['message'] = message;
    return data;
  }
}

class Profile {
  int? userId;
  String? type;
  String? country;
  String? isDocSubmitted;
  String? isDocVerified;
  String? isProfileSubmitted;
  String? isProfileVerified;
  String? front;
  String? back;
  String? updatedAt;
  String? createdAt;
  int? id;

  Profile(
      {this.userId,
        this.type,
        this.country,
        this.isDocSubmitted,
        this.isDocVerified,
        this.isProfileSubmitted,
        this.isProfileVerified,
        this.front,
        this.back,
        this.updatedAt,
        this.createdAt,
        this.id});

  Profile.fromJson(Map<String, dynamic> json) {
    userId = json['user_id'];
    type = json['type'];
    country = json['country'];
    isDocSubmitted = json['is_doc_submitted'];
    isDocVerified = json['is_doc_verified'];
    isProfileSubmitted = json['is_profile_submitted'];
    isProfileVerified = json['is_profile_verified'];
    front = json['front'];
    back = json['back'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['user_id'] = userId;
    data['type'] = type;
    data['country'] = country;
    data['is_doc_submitted'] = isDocSubmitted;
    data['is_doc_verified'] = isDocVerified;
    data['is_profile_submitted'] = isProfileSubmitted;
    data['is_profile_verified'] = isProfileVerified;
    data['front'] = front;
    data['back'] = back;
    data['updated_at'] = updatedAt;
    data['created_at'] = createdAt;
    data['id'] = id;
    return data;
  }
}
