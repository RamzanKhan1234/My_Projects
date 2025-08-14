class AssigneVendorCostPriceM {
  String? message;
  Data? data;

  AssigneVendorCostPriceM({this.message, this.data});

  AssigneVendorCostPriceM.fromJson(Map<String, dynamic> json) {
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
  String? vendorName;
  String? fruitandvegName;
  String? fruitvegCostprice;
  String? fruitvegId;
  String? vendorId;
  String? updatedAt;
  String? createdAt;
  int? id;

  Data({
    this.vendorName,
    this.fruitandvegName,
    this.fruitvegCostprice,
    this.fruitvegId,
    this.vendorId,
    this.updatedAt,
    this.createdAt,
    this.id,
  });

  Data.fromJson(Map<String, dynamic> json) {
    vendorName = json['vendor_name'];
    fruitandvegName = json['fruitandveg_name'];
    fruitvegCostprice = json['fruitveg_costprice'];
    fruitvegId = json['fruitveg_id'];
    vendorId = json['vendor_id'];
    updatedAt = json['updated_at'];
    createdAt = json['created_at'];
    id = json['id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['vendor_name'] = vendorName;
    data['fruitandveg_name'] = fruitandvegName;
    data['fruitveg_costprice'] = fruitvegCostprice;
    data['fruitveg_id'] = fruitvegId;
    data['vendor_id'] = vendorId;
    data['updated_at'] = updatedAt;
    data['created_at'] = createdAt;
    data['id'] = id;
    return data;
  }
}
