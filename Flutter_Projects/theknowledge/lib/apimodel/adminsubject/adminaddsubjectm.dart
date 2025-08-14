class AdminAddSubjectM {
  Subjects? subjects;

  AdminAddSubjectM({this.subjects});

  AdminAddSubjectM.fromJson(Map<String, dynamic> json) {
    subjects =
        json['subjects'] != null ? Subjects.fromJson(json['subjects']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (subjects != null) {
      data['subjects'] = subjects!.toJson();
    }
    return data;
  }
}

class Subjects {
  String? clas;
  String? subjects;
  String? updatedAt;
  String? createdAt;
  int? id;

  Subjects({this.clas, this.subjects, this.updatedAt, this.createdAt, this.id});

  Subjects.fromJson(Map<String, dynamic> json) {
    clas = json['class'];
    subjects = json['subjects'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['class'] = clas;
    data['subjects'] = subjects;
    data['updated_at'] = updatedAt;
    data['created_at'] = createdAt;
    data['id'] = id;
    return data;
  }
}
