class CardSelectionModel {
  String? message;
  String? price;
  String? type;
  String? validity;

  CardSelectionModel({this.message, this.price, this.type, this.validity});

  CardSelectionModel.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    price = json['price'];
    type = json['type'];
    validity = json['validity'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    data['price'] = price;
    data['type'] = type;
    data['validity'] = validity;
    return data;
  }
}
