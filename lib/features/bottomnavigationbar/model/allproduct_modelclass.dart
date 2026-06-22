// To parse this JSON data, do
//
//     final allProductModelClass = allProductModelClassFromJson(jsonString);

import 'dart:convert';

AllProductModelClass allProductModelClassFromJson(String str) =>
    AllProductModelClass.fromJson(json.decode(str));

String allProductModelClassToJson(AllProductModelClass data) =>
    json.encode(data.toJson());

class AllProductModelClass {
  bool? success;
  String? message;
  Data? data;

  AllProductModelClass({this.success, this.message, this.data});

  factory AllProductModelClass.fromJson(Map<String, dynamic> json) =>
      AllProductModelClass(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
    "success": success,
    "message": message,
    "data": data?.toJson(),
  };
}

class Data {
  int? status;
  List<AllProductList>? allProductList;

  Data({this.status, this.allProductList});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    status: json["status"],
    allProductList: json["All_product_list"] == null
        ? []
        : List<AllProductList>.from(
            json["All_product_list"]!.map((x) => AllProductList.fromJson(x)),
          ),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "All_product_list": allProductList == null
        ? []
        : List<dynamic>.from(allProductList!.map((x) => x.toJson())),
  };
}

class AllProductList {
  int? id;
  int? branchId;
  int? categoryId;
  String? productName;
  String? productImage;
  String? description;
  Karatage? karatage;
  MaterialColour? materialColour;
  String? grossWeight;
  Metal? metal;
  Brand? brand;
  dynamic gender;
  Occasion? occasion;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? stars;

  AllProductList({
    this.id,
    this.branchId,
    this.categoryId,
    this.productName,
    this.productImage,
    this.description,
    this.karatage,
    this.materialColour,
    this.grossWeight,
    this.metal,
    this.brand,
    this.gender,
    this.occasion,
    this.createdAt,
    this.updatedAt,
    this.stars,
  });

  factory AllProductList.fromJson(Map<String, dynamic> json) => AllProductList(
    id: json["id"],
    branchId: json["branchId"],
    categoryId: json["categoryId"],
    productName: json["product_name"],
    productImage: json["product_image"],
    description: json["description"],
    karatage: karatageValues.map[json["karatage"]]!,
    materialColour: materialColourValues.map[json["material_colour"]]!,
    grossWeight: json["gross_weight"],
    metal: metalValues.map[json["metal"]]!,
    brand: brandValues.map[json["brand"]]!,
    gender: json["gender"],
    occasion: occasionValues.map[json["occasion"]]!,
    createdAt: json["created_at"] == null
        ? null
        : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null
        ? null
        : DateTime.parse(json["updated_at"]),
    stars: json["stars"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "branchId": branchId,
    "categoryId": categoryId,
    "product_name": productName,
    "product_image": productImage,
    "description": description,
    "karatage": karatageValues.reverse[karatage],
    "material_colour": materialColourValues.reverse[materialColour],
    "gross_weight": grossWeight,
    "metal": metalValues.reverse[metal],
    "brand": brandValues.reverse[brand],
    "gender": gender,
    "occasion": occasionValues.reverse[occasion],
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "stars": stars,
  };
}

enum Brand { THANGALS }

final brandValues = EnumValues({"Thangals": Brand.THANGALS});

enum Karatage { THE_18_K, THE_925 }

final karatageValues = EnumValues({
  "18k": Karatage.THE_18_K,
  "92.5": Karatage.THE_925,
});

enum MaterialColour { ROSE, SILVER, YELLOW }

final materialColourValues = EnumValues({
  "Rose": MaterialColour.ROSE,
  "Silver": MaterialColour.SILVER,
  "Yellow": MaterialColour.YELLOW,
});

enum Metal { GOLD, SILVER }

final metalValues = EnumValues({"Gold": Metal.GOLD, "Silver": Metal.SILVER});

enum Occasion { CASUAL, SPECIAL }

final occasionValues = EnumValues({
  "casual": Occasion.CASUAL,
  "Special": Occasion.SPECIAL,
});

class EnumValues<T> {
  Map<String, T> map;
  late Map<T, String> reverseMap;

  EnumValues(this.map);

  Map<T, String> get reverse {
    reverseMap = map.map((k, v) => MapEntry(v, k));
    return reverseMap;
  }
}
