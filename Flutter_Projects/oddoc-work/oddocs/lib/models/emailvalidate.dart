class EmailCheckModel {
  bool isSuccess;

  EmailCheckModel({required this.isSuccess});

  factory EmailCheckModel.fromJson(bool json) {
    return EmailCheckModel(isSuccess: json);
  }

  Map<String, dynamic> toJson() {
    return {'isSuccess': isSuccess};
  }
}
