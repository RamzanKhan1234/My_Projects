class ViewSpecificSellShipmentM {
  String? message;
  List<Data>? data;

  ViewSpecificSellShipmentM({this.message, this.data});

  ViewSpecificSellShipmentM.fromJson(Map<String, dynamic> json) {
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
  String? date;
  String? billSerial;
  String? fruitandvegName;
  String? costPrice;
  String? sellPrice;
  String? itemQuantity;
  String? customerId;
  String? customerName;
  String? fruitId;
  String? vendorId;
  String? shipmentId;
  String? createdAt;
  String? updatedAt;

  Data({
    this.id,
    this.date,
    this.billSerial,
    this.fruitandvegName,
    this.costPrice,
    this.sellPrice,
    this.itemQuantity,
    this.customerId,
    this.customerName,
    this.fruitId,
    this.vendorId,
    this.shipmentId,
    this.createdAt,
    this.updatedAt,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    date = json['date'];
    billSerial = json['bill_serial'];
    fruitandvegName = json['fruitandveg_name'];
    costPrice = json['cost_price'];
    sellPrice = json['sell_price'];
    itemQuantity = json['item_quantity'];
    customerId = json['customer_id'];
    customerName = json['customer_name'];
    fruitId = json['fruit_id'];
    vendorId = json['vendor_id'];
    shipmentId = json['shipment_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['date'] = date;
    data['bill_serial'] = billSerial;
    data['fruitandveg_name'] = fruitandvegName;
    data['cost_price'] = costPrice;
    data['sell_price'] = sellPrice;
    data['item_quantity'] = itemQuantity;
    data['customer_id'] = customerId;
    data['customer_name'] = customerName;
    data['fruit_id'] = fruitId;
    data['vendor_id'] = vendorId;
    data['shipment_id'] = shipmentId;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
