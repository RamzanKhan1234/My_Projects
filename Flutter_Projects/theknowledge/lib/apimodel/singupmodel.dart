// class Signup {
//   User? user;
//   String? token;

//   Signup({this.user, this.token});

//   Signup.fromJson(Map<String, dynamic> json) {
//     user = json['user'] != null ? User.fromJson(json['user']) : null;
//     token = json['token'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     if (user != null) {
//       data['user'] = user!.toJson();
//     }
//     data['token'] = token;
//     return data;
//   }
// }

// class User {
//   String? name;
//   String? email;
//   String? usertype;
//   String? updatedAt;
//   String? createdAt;
//   int? id;

//   User(
//       {this.name,
//       this.email,
//       this.usertype,
//       this.updatedAt,
//       this.createdAt,
//       this.id});

//   User.fromJson(Map<String, dynamic> json) {
//     name = json['name'];
//     email = json['email'];
//     usertype = json['usertype'];
//     updatedAt = json['updated_at'];
//     createdAt = json['created_at'];
//     id = json['id'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = <String, dynamic>{};
//     data['name'] = name;
//     data['email'] = email;
//     data['usertype'] = usertype;
//     data['updated_at'] = updatedAt;
//     data['created_at'] = createdAt;
//     data['id'] = id;
//     return data;
//   }
// }

class Regisration {
  User? user;
  String? token;
  String? message;

  Regisration({this.user, this.token, this.message});

  Regisration.fromJson(Map<String, dynamic> json) {
    user = json['user'] != null ? User.fromJson(json['user']) : null;
    token = json['token'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (user != null) {
      data['user'] = user!.toJson();
    }
    data['token'] = token;
    data['message'] = message;
    return data;
  }
}

class User {
  String? name;
  String? email;
  String? usertype;
  String? updatedAt;
  String? createdAt;
  int? id;

  User(
      {this.name,
      this.email,
      this.usertype,
      this.updatedAt,
      this.createdAt,
      this.id});

  User.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    email = json['email'];
    usertype = json['usertype'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['email'] = email;
    data['usertype'] = usertype;
    data['updated_at'] = updatedAt;
    data['created_at'] = createdAt;
    data['id'] = id;
    return data;
  }
}
