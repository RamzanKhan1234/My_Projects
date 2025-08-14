class AdminViewSubjectM {
  List<Subjects>? subjects;
  String? message;

  AdminViewSubjectM({this.subjects, this.message});

  AdminViewSubjectM.fromJson(Map<String, dynamic> json) {
    if (json['subjects'] != null) {
      subjects = <Subjects>[];
      json['subjects'].forEach((v) {
        subjects!.add(Subjects.fromJson(v));
      });
    }
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (subjects != null) {
      data['subjects'] = subjects!.map((v) => v.toJson()).toList();
    }
    data['message'] = message;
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
