class VendorShipmentDetCostM {
  String? message;
  List<Data>? data;

  VendorShipmentDetCostM({this.message, this.data});

  VendorShipmentDetCostM.fromJson(Map<String, dynamic> json) {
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
  int? vendorId;
  String? verdorName;

  Data({this.vendorId, this.verdorName});

  Data.fromJson(Map<String, dynamic> json) {
    vendorId = json['vendor_id'];
    verdorName = json['verdor_name'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['vendor_id'] = vendorId;
    data['verdor_name'] = verdorName;
    return data;
  }
}
