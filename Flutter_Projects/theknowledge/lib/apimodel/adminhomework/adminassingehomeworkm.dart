class AdminAssingeHomeWorkM {
  String? message;
  String? filePath;
  Property? property;

  AdminAssingeHomeWorkM({this.message, this.filePath, this.property});

  AdminAssingeHomeWorkM.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    filePath = json['file_path'];
    property =
        json['property'] != null ? Property.fromJson(json['property']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['file_path'] = filePath;
    if (property != null) {
      data['property'] = property!.toJson();
    }
    return data;
  }
}

class Property {
  String? clas;
  String? subject;
  String? date;
  String? empty;

  Property({this.clas, this.subject, this.date, this.empty});

  Property.fromJson(Map<String, dynamic> json) {
    clas = json['class'];
    subject = json['subject'];
    date = json['date'];
    empty = json['empty'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['class'] = clas;
    data['subject'] = subject;
    data['date'] = date;
    data['empty'] = empty;
    return data;
  }
}
