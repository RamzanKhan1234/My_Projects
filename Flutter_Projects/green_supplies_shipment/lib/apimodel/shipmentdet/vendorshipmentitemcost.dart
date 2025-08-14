class VendorShipmentItemCostM {
  String? message;
  List<Data>? data;

  VendorShipmentItemCostM({this.message, this.data});

  VendorShipmentItemCostM.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['message'] = message;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? id;
  String? fruitandvegName;
  String? costPrice;
  String? itemQuantity;
  String? fruitId;
  String? vendorId;
  String? shipmentId;
  String? createdAt;
  String? updatedAt;

  Data({
    this.id,
    this.fruitandvegName,
    this.costPrice,
    this.itemQuantity,
    this.fruitId,
    this.vendorId,
    this.shipmentId,
    this.createdAt,
    this.updatedAt,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fruitandvegName = json['fruitandveg_name'];
    costPrice = json['cost_price'];
    itemQuantity = json['item_quantity'];
    fruitId = json['fruit_id'];
    vendorId = json['vendor_id'];
    shipmentId = json['shipment_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['fruitandveg_name'] = fruitandvegName;
    data['cost_price'] = costPrice;
    data['item_quantity'] = itemQuantity;
    data['fruit_id'] = fruitId;
    data['vendor_id'] = vendorId;
    data['shipment_id'] = shipmentId;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
