class AdminAssigneTeachSubM {
  List<AssignedSubjects>? assignedSubjects;
  String? message;

  AdminAssigneTeachSubM({this.assignedSubjects, this.message});

  AdminAssigneTeachSubM.fromJson(Map<String, dynamic> json) {
    if (json['assignedSubjects'] != null) {
      assignedSubjects = (json['assignedSubjects'] as List)
          .map((v) => AssignedSubjects.fromJson(v))
          .toList();
    }
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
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
  String? teacherName;
  String? teacherId;
  String? className; // Renamed to avoid using 'class' as a variable name
  String? subject;
  String? createdAt;
  String? updatedAt;

  AssignedSubjects({
    this.id,
    this.teacherName,
    this.teacherId,
    this.className,
    this.subject,
    this.createdAt,
    this.updatedAt,
  });

  AssignedSubjects.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    teacherName = json['teachername'];
    teacherId = json['teacherid'];
    className = json['class'];
    subject = json['subject'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['id'] = id;
    data['teachername'] = teacherName;
    data['teacherid'] = teacherId;
    data['class'] = className;
    data['subject'] = subject;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
