class AdminViewAssigneTeacherSub {
  List<AssignedSubjects>? assignedSubjects;
  String? message;

  AdminViewAssigneTeacherSub({this.assignedSubjects, this.message});

  AdminViewAssigneTeacherSub.fromJson(Map<String, dynamic> json) {
    if (json['assignedSubjects'] != null) {
      assignedSubjects = <AssignedSubjects>[];
      json['assignedSubjects'].forEach((v) {
        assignedSubjects!.add(AssignedSubjects.fromJson(v));
      });
    }
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (assignedSubjects != null) {
      data['assignedSubjects'] =
          assignedSubjects!.map((v) => v.toJson()).toList();
    }
    data['message'] = message;
    return data;
  }
}

class AssignedSubjects {
  int? id;
  String? teachername;
  String? teacherid;
  String? clas;
  String? subject;
  String? createdAt;
  String? updatedAt;

  AssignedSubjects(
      {this.id,
      this.teachername,
      this.teacherid,
      this.clas,
      this.subject,
      this.createdAt,
      this.updatedAt});

  AssignedSubjects.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    teachername = json['teachername'];
    teacherid = json['teacherid'];
    clas = json['class'];
    subject = json['subject'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['teachername'] = teachername;
    data['teacherid'] = teacherid;
    data['class'] = clas;
    data['subject'] = subject;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
