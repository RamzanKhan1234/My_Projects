class AdminAddTeacherAttendaneM {
  String? message;
  Data? data;

  AdminAddTeacherAttendaneM({this.message, this.data});

  AdminAddTeacherAttendaneM.fromJson(Map<String, dynamic> json) {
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
  String? name;
  String? teacherid;
  String? date;
  String? attendance;
  String? empty;
  String? updatedAt;
  String? createdAt;
  int? id;

  Data(
      {this.name,
      this.teacherid,
      this.date,
      this.attendance,
      this.empty,
      this.updatedAt,
      this.createdAt,
      this.id});

  Data.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    teacherid = json['teacherid'];
    date = json['date'];
    attendance = json['attendance'];
    empty = json['empty'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['teacherid'] = teacherid;
    data['date'] = date;
    data['attendance'] = attendance;
    data['empty'] = empty;
    data['updated_at'] = updatedAt;
    data['created_at'] = createdAt;
    data['id'] = id;
    return data;
  }
}
