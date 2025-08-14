class AdminAddStdDet {
  String? name;
  String? rollNo;
  String? subjects;
  String? section;
  String? clas;
  String? city;
  String? fees;
  String? userId;
  String? updatedAt;
  String? createdAt;
  int? id;

  AdminAddStdDet({
    this.name,
    this.rollNo,
    this.subjects,
    this.section,
    this.clas,
    this.city,
    this.fees,
    this.userId,
    this.updatedAt,
    this.createdAt,
    this.id,
  });

  AdminAddStdDet.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    rollNo = json['roll_no'];
    subjects = json['subjects'];
    section = json['section'];
    clas = json['class'];
    city = json['city'];
    fees = json['fees'];
    userId = json['user_id'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['roll_no'] = rollNo;
    data['subjects'] = subjects;
    data['section'] = section;
    data['class'] = clas;
    data['city'] = city;
    data['fees'] = fees;
    data['user_id'] = userId;
    data['updated_at'] = updatedAt;
    data['created_at'] = createdAt;
    data['id'] = id;
    return data;
  }
}
