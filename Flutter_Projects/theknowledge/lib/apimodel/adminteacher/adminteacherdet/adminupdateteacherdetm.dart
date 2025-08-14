class AdminUpdateTeacherDetM {
  String? message;

  AdminUpdateTeacherDetM({this.message});

  AdminUpdateTeacherDetM.fromJson(Map<String, dynamic> json) {
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    return data;
  }
}
