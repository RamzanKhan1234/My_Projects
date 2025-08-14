class AdminUpdateStudentDetM {
  String? message;
  Data? data;

  AdminUpdateStudentDetM({this.message, this.data});

  AdminUpdateStudentDetM.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  int? id;
  String? name;
  String? rollNo;
  String? subjects;
  String? section;
  String? clas;
  String? city;
  int? fees;
  String? userId;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.id,
      this.name,
      this.rollNo,
      this.subjects,
      this.section,
      this.clas,
      this.city,
      this.fees,
      this.userId,
      this.createdAt,
      this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    rollNo = json['roll_no'];
    subjects = json['subjects'];
    section = json['section'];
    clas = json['class'];
    city = json['city'];
    fees = json['fees'];
    userId = json['user_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['roll_no'] = rollNo;
    data['subjects'] = subjects;
    data['section'] = section;
    data['class'] = clas;
    data['city'] = city;
    data['fees'] = fees;
    data['user_id'] = userId;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
