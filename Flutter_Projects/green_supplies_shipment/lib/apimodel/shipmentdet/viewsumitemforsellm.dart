class ViewSumItemForSellM {
  String? message;
  String? shipmentId;
  List<Itemssumforsell>? itemssumforsell;

  ViewSumItemForSellM({this.message, this.shipmentId, this.itemssumforsell});

  ViewSumItemForSellM.fromJson(Map<String, dynamic> json) {
    message = json['message'];
    shipmentId = json['shipment_id'];
    if (json['itemssumforsell'] != null) {
      itemssumforsell = <Itemssumforsell>[];
      json['itemssumforsell'].forEach((v) {
        itemssumforsell!.add(new Itemssumforsell.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['message'] = this.message;
    data['shipment_id'] = this.shipmentId;
    if (this.itemssumforsell != null) {
      data['itemssumforsell'] = this.itemssumforsell!
          .map((v) => v.toJson())
          .toList();
    }
    return data;
  }
}

class Itemssumforsell {
  String? fruitId;
  String? vendorId;
  String? fruitandvegName;
  int? totalQuantity;
  String? costPrice;

  Itemssumforsell({
    this.fruitId,
    this.vendorId,
    this.fruitandvegName,
    this.totalQuantity,
    this.costPrice,
  });

  Itemssumforsell.fromJson(Map<String, dynamic> json) {
    fruitId = json['fruit_id'];
    vendorId = json['vendor_id'];
    fruitandvegName = json['fruitandveg_name'];
    totalQuantity = json['total_quantity'];
    costPrice = json['cost_price'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['fruit_id'] = this.fruitId;
    data['vendor_id'] = this.vendorId;
    data['fruitandveg_name'] = this.fruitandvegName;
    data['total_quantity'] = this.totalQuantity;
    data['cost_price'] = this.costPrice;
    return data;
  }
}
