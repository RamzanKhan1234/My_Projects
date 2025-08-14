class AdminViewStdAttendanceBydcsM {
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

  AdminViewStdAttendanceBydcsM(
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

  AdminViewStdAttendanceBydcsM.fromJson(Map<String, dynamic> json) {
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
