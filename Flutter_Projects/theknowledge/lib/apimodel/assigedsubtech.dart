class AssignedSub {
  Assignedsubteac? assignedsubteac;

  AssignedSub({this.assignedsubteac});

  AssignedSub.fromJson(Map<String, dynamic> json) {
    assignedsubteac = json['assignedsubteac'] != null
        ? Assignedsubteac.fromJson(json['assignedsubteac'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (assignedsubteac != null) {
      data['assignedsubteac'] = assignedsubteac!.toJson();
    }
    return data;
  }
}

class Assignedsubteac {
  String? teachername;
  String? teacherid;
  String? clas;
  String? subject;
  String? updatedAt;
  String? createdAt;
  int? id;

  Assignedsubteac(
      {this.teachername,
      this.teacherid,
      this.clas,
      this.subject,
      this.updatedAt,
      this.createdAt,
      this.id});

  Assignedsubteac.fromJson(Map<String, dynamic> json) {
    teachername = json['teachername'];
    teacherid = json['teacherid'];
    clas = json['class'];
    subject = json['subject'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['teachername'] = teachername;
    data['teacherid'] = teacherid;
    data['class'] = clas;
    data['subject'] = subject;
    data['updated_at'] = updatedAt;
    data['created_at'] = createdAt;
    data['id'] = id;
    return data;
  }
}
