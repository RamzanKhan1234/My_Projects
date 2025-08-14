class AdminViewSpecificVendorCostPriceM {
  String? message;
  List<Data>? data;

  AdminViewSpecificVendorCostPriceM({this.message, this.data});

  AdminViewSpecificVendorCostPriceM.fromJson(Map<String, dynamic> json) {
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
  String? vendorName;
  String? fruitandvegName;
  String? fruitvegCostprice;
  String? fruitvegId;
  String? vendorId;
  String? createdAt;
  String? updatedAt;

  Data({
    this.id,
    this.vendorName,
    this.fruitandvegName,
    this.fruitvegCostprice,
    this.fruitvegId,
    this.vendorId,
    this.createdAt,
    this.updatedAt,
  });

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    vendorName = json['vendor_name'];
    fruitandvegName = json['fruitandveg_name'];
    fruitvegCostprice = json['fruitveg_costprice'];
    fruitvegId = json['fruitveg_id'];
    vendorId = json['vendor_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['vendor_name'] = vendorName;
    data['fruitandveg_name'] = fruitandvegName;
    data['fruitveg_costprice'] = fruitvegCostprice;
    data['fruitveg_id'] = fruitvegId;
    data['vendor_id'] = vendorId;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
