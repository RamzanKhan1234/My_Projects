class AdminViewStudentSubjectByUserIdM {
  int? id;
  String? rollNo;
  String? stdName;
  String? clas;
  String? subject;
  String? stdId;
  String? createdAt;
  String? updatedAt;

  AdminViewStudentSubjectByUserIdM(
      {this.id,
      this.rollNo,
      this.stdName,
      this.clas,
      this.subject,
      this.stdId,
      this.createdAt,
      this.updatedAt});

  AdminViewStudentSubjectByUserIdM.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    rollNo = json['roll_no'];
    stdName = json['std_name'];
    clas = json['class'];
    subject = json['subject'];
    stdId = json['std_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['roll_no'] = rollNo;
    data['std_name'] = stdName;
    data['class'] = clas;
    data['subject'] = subject;
    data['std_id'] = stdId;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
