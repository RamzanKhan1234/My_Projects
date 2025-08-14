class StockDetM {
  String? shipmentId;
  List<Stock>? stock;

  StockDetM({this.shipmentId, this.stock});

  StockDetM.fromJson(Map<String, dynamic> json) {
    shipmentId = json['shipment_id'];
    if (json['stock'] != null) {
      stock = <Stock>[];
      json['stock'].forEach((v) {
        stock!.add(Stock.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['shipment_id'] = shipmentId;
    if (stock != null) {
      data['stock'] = stock!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Stock {
  String? vendorId;
  String? fruitId;
  String? fruitandvegName;
  int? totalQuantity;
  int? soldQuantity;
  int? remainingStock;
  int? excessQuantity;

  Stock({
    this.vendorId,
    this.fruitId,
    this.fruitandvegName,
    this.totalQuantity,
    this.soldQuantity,
    this.remainingStock,
    this.excessQuantity,
  });

  Stock.fromJson(Map<String, dynamic> json) {
    vendorId = json['vendor_id'];
    fruitId = json['fruit_id'];
    fruitandvegName = json['fruitandveg_name'];
    totalQuantity = json['total_quantity'];
    soldQuantity = json['sold_quantity'];
    remainingStock = json['remaining_stock'];
    excessQuantity = json['excess_quantity'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['vendor_id'] = vendorId;
    data['fruit_id'] = fruitId;
    data['fruitandveg_name'] = fruitandvegName;
    data['total_quantity'] = totalQuantity;
    data['sold_quantity'] = soldQuantity;
    data['remaining_stock'] = remainingStock;
    data['excess_quantity'] = excessQuantity;
    return data;
  }
}
