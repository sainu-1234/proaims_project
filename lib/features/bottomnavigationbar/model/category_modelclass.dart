// To parse this JSON data, do
//
//     final categoryModelClass = categoryModelClassFromJson(jsonString);

import 'dart:convert';

CategoryModelClass categoryModelClassFromJson(String str) =>
    CategoryModelClass.fromJson(json.decode(str));

String categoryModelClassToJson(CategoryModelClass data) =>
    json.encode(data.toJson());

class CategoryModelClass {
  bool? success;
  String? message;
  Data? data;

  CategoryModelClass({this.success, this.message, this.data});

  factory CategoryModelClass.fromJson(Map<String, dynamic> json) =>
      CategoryModelClass(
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
  List<CategoryList>? categoryList;
  List<LatestProductList>? latestProductList;

  Data({this.status, this.categoryList, this.latestProductList});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    status: json["status"],
    categoryList: json["category_list"] == null
        ? []
        : List<CategoryList>.from(
            json["category_list"]!.map((x) => CategoryList.fromJson(x)),
          ),
    latestProductList: json["Latest_product_list"] == null
        ? []
        : List<LatestProductList>.from(
            json["Latest_product_list"]!.map(
              (x) => LatestProductList.fromJson(x),
            ),
          ),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "category_list": categoryList == null
        ? []
        : List<dynamic>.from(categoryList!.map((x) => x.toJson())),
    "Latest_product_list": latestProductList == null
        ? []
        : List<dynamic>.from(latestProductList!.map((x) => x.toJson())),
  };
}

class CategoryList {
  int? id;
  int? branchId;
  String? category;
  String? categoryImage;
  DateTime? createdAt;
  DateTime? updatedAt;

  CategoryList({
    this.id,
    this.branchId,
    this.category,
    this.categoryImage,
    this.createdAt,
    this.updatedAt,
  });

  factory CategoryList.fromJson(Map<String, dynamic> json) => CategoryList(
    id: json["id"],
    branchId: json["branchId"],
    category: json["category"],
    categoryImage: json["category_image"],
    createdAt: json["created_at"] == null
        ? null
        : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null
        ? null
        : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "branchId": branchId,
    "category": category,
    "category_image": categoryImage,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}

class LatestProductList {
  int? id;
  int? branchId;
  int? categoryId;
  String? productName;
  String? productImage;
  String? description;
  dynamic karatage;
  dynamic materialColour;
  dynamic grossWeight;
  dynamic metal;
  dynamic brand;
  dynamic gender;
  dynamic occasion;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? stars;

  LatestProductList({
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

  factory LatestProductList.fromJson(Map<String, dynamic> json) =>
      LatestProductList(
        id: json["id"],
        branchId: json["branchId"],
        categoryId: json["categoryId"],
        productName: json["product_name"],
        productImage: json["product_image"],
        description: json["description"],
        karatage: json["karatage"],
        materialColour: json["material_colour"],
        grossWeight: json["gross_weight"],
        metal: json["metal"],
        brand: json["brand"],
        gender: json["gender"],
        occasion: json["occasion"],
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
    "karatage": karatage,
    "material_colour": materialColour,
    "gross_weight": grossWeight,
    "metal": metal,
    "brand": brand,
    "gender": gender,
    "occasion": occasion,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
    "stars": stars,
  };
}
