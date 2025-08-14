class AdminDeleteStduentSubjectByIdM {
  String? message;
  int? deletedId;

  AdminDeleteStduentSubjectByIdM({this.message, this.deletedId});

  AdminDeleteStduentSubjectByIdM.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    deletedId = json['deleted_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['deleted_id'] = deletedId;
    return data;
  }
}
