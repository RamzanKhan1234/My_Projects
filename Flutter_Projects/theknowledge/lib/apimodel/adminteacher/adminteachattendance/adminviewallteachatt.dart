class AdminViewTeacherAttendaneM {
  final int id;
  final String name;
  final String teacherid;
  final String date;
  final String attendance;
  final String? empty;
  final String createdAt;
  final String updatedAt;

  AdminViewTeacherAttendaneM({
    required this.id,
    required this.name,
    required this.teacherid,
    required this.date,
    required this.attendance,
    this.empty,
    required this.createdAt,
    required this.updatedAt,
  });

  // Factory constructor to create an instance from JSON
  factory AdminViewTeacherAttendaneM.fromJson(Map<String, dynamic> json) {
    return AdminViewTeacherAttendaneM(
      id: json['id'],
      name: json['name'],
      teacherid: json['teacherid'],
      date: json['date'],
      attendance: json['attendance'],
      empty: json['empty'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  // Method to convert an instance to a JSON object
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'teacherid': teacherid,
      'date': date,
      'attendance': attendance,
      'empty': empty,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}
