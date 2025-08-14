class AdminUpdateAssigneHomeWorkPdfById {
  String? message;
  String? filePath;

  AdminUpdateAssigneHomeWorkPdfById({this.message, this.filePath});

  AdminUpdateAssigneHomeWorkPdfById.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    filePath = json['file_path'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['file_path'] = filePath;
    return data;
  }
}
