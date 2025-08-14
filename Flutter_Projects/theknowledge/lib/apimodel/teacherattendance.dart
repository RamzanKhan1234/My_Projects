class StoreAttendance {
  Attendance? attendance;

  StoreAttendance({this.attendance});

  StoreAttendance.fromJson(Map<String, dynamic> json) {
    attendance = json['attendance'] != null
        ? Attendance.fromJson(json['attendance'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (attendance != null) {
      data['attendance'] = attendance!.toJson();
    }
    return data;
  }
}

class Attendance {
  String? stdName;
  String? rollNo;
  String? subject;
  String? clas;
  String? attendance;
  String? stdId;
  String? updatedAt;
  String? createdAt;
  int? id;

  Attendance(
      {this.stdName,
      this.rollNo,
      this.subject,
      this.clas,
      this.attendance,
      this.stdId,
      this.updatedAt,
      this.createdAt,
      this.id});

  Attendance.fromJson(Map<String, dynamic> json) {
    stdName = json['std_name'];
    rollNo = json['roll_no'];
    subject = json['subject'];
    clas = json['class'];
    attendance = json['attendance'];
    stdId = json['std_id'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['std_name'] = stdName;
    data['roll_no'] = rollNo;
    data['subject'] = subject;
    data['class'] = clas;
    data['attendance'] = attendance;
    data['std_id'] = stdId;
    data['updated_at'] = updatedAt;
    data['created_at'] = createdAt;
    data['id'] = id;
    return data;
  }
}
