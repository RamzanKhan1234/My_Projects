class AdminViewAllTeacher {
  List<Userlist>? userlist;

  AdminViewAllTeacher({this.userlist});

  AdminViewAllTeacher.fromJson(Map<String, dynamic> json) {
    if (json['userlist'] != null) {
      userlist = <Userlist>[];
      json['userlist'].forEach((v) {
        userlist!.add(Userlist.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (userlist != null) {
      data['userlist'] = userlist!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Userlist {
  User? user;
  String? details;

  Userlist({this.user, this.details});

  Userlist.fromJson(Map<String, dynamic> json) {
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    details = json['details'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (user != null) {
      data['user'] = user!.toJson();
    }
    data['details'] = details;
    return data;
  }
}

class User {
  int? id;
  String? name;
  String? email;
  String? usertype;
  String? emailVerifiedAt;
  String? createdAt;
  String? updatedAt;

  User(
      {this.id,
      this.name,
      this.email,
      this.usertype,
      this.emailVerifiedAt,
      this.createdAt,
      this.updatedAt});

  User.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    usertype = json['usertype'];
    emailVerifiedAt = json['email_verified_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['email'] = email;
    data['usertype'] = usertype;
    data['email_verified_at'] = emailVerifiedAt;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
