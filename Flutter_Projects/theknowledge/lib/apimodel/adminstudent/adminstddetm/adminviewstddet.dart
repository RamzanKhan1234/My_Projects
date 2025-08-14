class AdminViewStudentDetM {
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

  AdminViewStudentDetM(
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

  AdminViewStudentDetM.fromJson(Map<String, dynamic> json) {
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
