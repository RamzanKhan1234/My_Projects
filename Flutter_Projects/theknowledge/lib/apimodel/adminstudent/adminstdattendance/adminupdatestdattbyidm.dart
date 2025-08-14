class AdminUpdateStudentAttendanceById {
  String? message;
  Data? data;

  AdminUpdateStudentAttendanceById({this.message, this.data});

  AdminUpdateStudentAttendanceById.fromJson(Map<String, dynamic> json) {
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
  String? stdName;
  String? rollNo;
  String? subject;
  String? clas;
  String? date;
  String? attendance;
  String? stdId;
  String? createdAt;
  String? updatedAt;

  Data(
      {this.id,
      this.stdName,
      this.rollNo,
      this.subject,
      this.clas,
      this.date,
      this.attendance,
      this.stdId,
      this.createdAt,
      this.updatedAt});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    stdName = json['std_name'];
    rollNo = json['roll_no'];
    subject = json['subject'];
    clas = json['class'];
    date = json['date'];
    attendance = json['attendance'];
    stdId = json['std_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['std_name'] = stdName;
    data['roll_no'] = rollNo;
    data['subject'] = subject;
    data['class'] = clas;
    data['date'] = date;
    data['attendance'] = attendance;
    data['std_id'] = stdId;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
