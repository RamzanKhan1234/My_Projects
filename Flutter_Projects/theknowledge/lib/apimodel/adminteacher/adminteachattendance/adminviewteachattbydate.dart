class AdminViewTeacherAttendaneByDateM {
  String? message;
  List<Data>? data;

  AdminViewTeacherAttendaneByDateM({this.message, this.data});

  AdminViewTeacherAttendaneByDateM.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? id;
  String? name;
  String? teacherid;
  String? date;
  String? attendance;
  String? empty;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.id,
      this.name,
      this.teacherid,
      this.date,
      this.attendance,
      this.empty,
      this.createdAt,
      this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    teacherid = json['teacherid'];
    date = json['date'];
    attendance = json['attendance'];
    empty = json['empty'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['teacherid'] = teacherid;
    data['date'] = date;
    data['attendance'] = attendance;
    data['empty'] = empty;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
