class SellShipmentM {
  String? message;
  int? billSerial;
  List<Items>? items;

  SellShipmentM({
    this.message,
    this.billSerial,
    this.items,
    required String date,
    required String customerId,
    required String customerName,
  });

  SellShipmentM.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    billSerial = json['bill_serial'];
    if (json['items'] != null) {
      items = <Items>[];
      json['items'].forEach((v) {
        items!.add(new Items.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    data['bill_serial'] = this.billSerial;
    if (this.items != null) {
      data['items'] = this.items!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Items {
  int? billSerial;
  String? date;
  String? fruitandvegName;
  String? costPrice;
  String? sellPrice;
  String? itemQuantity;
  String? customerId;
  String? customerName;
  String? fruitId;
  String? vendorId;
  String? shipmentId;
  String? updatedAt;
  String? createdAt;
  int? id;

  Items({
    this.billSerial,
    this.date,
    this.fruitandvegName,
    this.costPrice,
    this.sellPrice,
    this.itemQuantity,
    this.customerId,
    this.customerName,
    this.fruitId,
    this.vendorId,
    this.shipmentId,
    this.updatedAt,
    this.createdAt,
    this.id,
  });

  Items.fromJson(Map<String, dynamic> json) {
    billSerial = json['bill_serial'];
    date = json['date'];
    fruitandvegName = json['fruitandveg_name'];
    costPrice = json['cost_price'];
    sellPrice = json['sell_price'];
    itemQuantity = json['item_quantity'];
    customerId = json['customer_id'];
    customerName = json['customer_name'];
    fruitId = json['fruit_id'];
    vendorId = json['vendor_id'];
    shipmentId = json['shipment_id'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['bill_serial'] = this.billSerial;
    data['date'] = this.date;
    data['fruitandveg_name'] = this.fruitandvegName;
    data['cost_price'] = this.costPrice;
    data['sell_price'] = this.sellPrice;
    data['item_quantity'] = this.itemQuantity;
    data['customer_id'] = this.customerId;
    data['customer_name'] = this.customerName;
    data['fruit_id'] = this.fruitId;
    data['vendor_id'] = this.vendorId;
    data['shipment_id'] = this.shipmentId;
    data['updated_at'] = this.updatedAt;
    data['created_at'] = this.createdAt;
    data['id'] = this.id;
    return data;
  }
}
