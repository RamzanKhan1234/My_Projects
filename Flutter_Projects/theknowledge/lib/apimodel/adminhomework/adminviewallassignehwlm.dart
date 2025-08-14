class AdminViewAllAssigneHomeWorkListM {
  int? id;
  String? clas;
  String? subject;
  String? date;
  String? empty;
  String? filePath;
  String? createdAt;
  String? updatedAt;

  AdminViewAllAssigneHomeWorkListM(
      {this.id,
      this.clas,
      this.subject,
      this.date,
      this.empty,
      this.filePath,
      this.createdAt,
      this.updatedAt});

  AdminViewAllAssigneHomeWorkListM.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    clas = json['class'];
    subject = json['subject'];
    date = json['date'];
    empty = json['empty'];
    filePath = json['file_path'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['class'] = clas;
    data['subject'] = subject;
    data['date'] = date;
    data['empty'] = empty;
    data['file_path'] = filePath;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
