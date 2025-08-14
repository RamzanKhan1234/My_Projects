class AdminAddStudentSubjectM {
  String? rollNo;
  String? stdName;
  String? clas;
  String? subject;
  String? stdId;
  String? updatedAt;
  String? createdAt;
  int? id;

  AdminAddStudentSubjectM(
      {this.rollNo,
      this.stdName,
      this.clas,
      this.subject,
      this.stdId,
      this.updatedAt,
      this.createdAt,
      this.id});

  AdminAddStudentSubjectM.fromJson(Map<String, dynamic> json) {
    rollNo = json['roll_no'];
    stdName = json['std_name'];
    clas = json['class'];
    subject = json['subject'];
    stdId = json['std_id'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['roll_no'] = rollNo;
    data['std_name'] = stdName;
    data['class'] = clas;
    data['subject'] = subject;
    data['std_id'] = stdId;
    data['updated_at'] = updatedAt;
    data['created_at'] = createdAt;
    data['id'] = id;
    return data;
  }
}
