class AddExpenseM {
  String? message;
  Data? data;

  AddExpenseM({this.message, this.data});

  AddExpenseM.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class Data {
  String? shipmentid;
  String? expensetype;
  String? amount;
  String? updatedAt;
  String? createdAt;
  int? id;

  Data({
    this.shipmentid,
    this.expensetype,
    this.amount,
    this.updatedAt,
    this.createdAt,
    this.id,
  });

  Data.fromJson(Map<String, dynamic> json) {
    shipmentid = json['shipmentid'];
    expensetype = json['expensetype'];
    amount = json['amount'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['shipmentid'] = shipmentid;
    data['expensetype'] = expensetype;
    data['amount'] = amount;
    data['updated_at'] = updatedAt;
    data['created_at'] = createdAt;
    data['id'] = id;
    return data;
  }
}
