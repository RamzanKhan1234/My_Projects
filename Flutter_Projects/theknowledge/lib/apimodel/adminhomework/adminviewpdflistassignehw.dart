class ListPdf {
  List<ListItem>? list;

  ListPdf({this.list});

  ListPdf.fromJson(Map<String, dynamic> json) {
    if (json['list'] != null) {
      list = <ListItem>[];
      json['list'].forEach((v) {
        list!.add(ListItem.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (list != null) {
      data['list'] = list!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class ListItem {
  int? id;
  String? className;
  String? subject;
  String? date;
  String? empty;
  String? filePath;
  String? createdAt;
  String? updatedAt;

  ListItem(
      {this.id,
      this.className,
      this.subject,
      this.date,
      this.empty,
      this.filePath,
      this.createdAt,
      this.updatedAt});

  ListItem.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    className = json['class'];
    subject = json['subject'];
    date = json['date'];
    empty = json['empty'];
    filePath = json['file_path'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['class'] = className; // Changed to match field name
    data['subject'] = subject;
    data['date'] = date;
    data['empty'] = empty;
    data['file_path'] = filePath;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
