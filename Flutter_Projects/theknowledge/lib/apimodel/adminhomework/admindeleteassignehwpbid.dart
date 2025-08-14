class AdminDeleteAssigneHomeWorkPdfById {
  String? message;
  String? deletedId;

  AdminDeleteAssigneHomeWorkPdfById({this.message, this.deletedId});

  AdminDeleteAssigneHomeWorkPdfById.fromJson(Map<String, dynamic> json) {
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
