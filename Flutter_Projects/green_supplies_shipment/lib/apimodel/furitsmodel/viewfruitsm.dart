class VegetableListM {
  List<VegetableList>? vegetableList;

  VegetableListM({this.vegetableList});

  VegetableListM.fromJson(Map<String, dynamic> json) {
    if (json['Vegetable List'] != null) {
      vegetableList = <VegetableList>[];
      json['Vegetable List'].forEach((v) {
        vegetableList!.add(VegetableList.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    if (vegetableList != null) {
      data['Vegetable List'] = vegetableList!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class VegetableList {
  int? id;
  String? fruitvegName;
  String? createdAt;
  String? updatedAt;

  VegetableList({this.id, this.fruitvegName, this.createdAt, this.updatedAt});

  VegetableList.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    fruitvegName = json['fruitveg_name'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['fruitveg_name'] = fruitvegName;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
