class AddShipmentDetM {
  String? message;
  Data? data;

  AddShipmentDetM({this.message, this.data});

  AddShipmentDetM.fromJson(Map<String, dynamic> json) {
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
  String? fruitandvegName;
  String? costPrice;
  String? itemQuantity;
  String? fruitId;
  String? vendorId;
  String? shipmentId;
  String? updatedAt;
  String? createdAt;
  int? id;

  Data({
    this.fruitandvegName,
    this.costPrice,
    this.itemQuantity,
    this.fruitId,
    this.vendorId,
    this.shipmentId,
    this.updatedAt,
    this.createdAt,
    this.id,
  });

  Data.fromJson(Map<String, dynamic> json) {
    fruitandvegName = json['fruitandveg_name'];
    costPrice = json['cost_price'];
    itemQuantity = json['item_quantity'];
    fruitId = json['fruit_id'];
    vendorId = json['vendor_id'];
    shipmentId = json['shipment_id'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['fruitandveg_name'] = fruitandvegName;
    data['cost_price'] = costPrice;
    data['item_quantity'] = itemQuantity;
    data['fruit_id'] = fruitId;
    data['vendor_id'] = vendorId;
    data['shipment_id'] = shipmentId;
    data['updated_at'] = updatedAt;
    data['created_at'] = createdAt;
    data['id'] = id;
    return data;
  }
}
