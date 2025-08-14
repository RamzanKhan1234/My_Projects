class GetSubjectByClass {
  List<Subjects>? subjects;

  GetSubjectByClass({this.subjects});

  GetSubjectByClass.fromJson(Map<String, dynamic> json) {
    if (json['subjects'] != null) {
      subjects = <Subjects>[];
      json['subjects'].forEach((v) {
        subjects!.add(Subjects.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (subjects != null) {
      data['subjects'] = subjects!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Subjects {
  int? id;
  String? clas;
  String? subjects;
  String? createdAt;
  String? updatedAt;

  Subjects({this.id, this.clas, this.subjects, this.createdAt, this.updatedAt});

  Subjects.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    clas = json['class'];
    subjects = json['subjects'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['class'] = clas;
    data['subjects'] = subjects;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
