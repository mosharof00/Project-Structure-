// To parse this JSON data, do
//
//     final categoryModel = categoryModelFromJson(jsonString);

import 'dart:convert';

CategoryModel categoryModelFromJson(String str) => CategoryModel.fromJson(json.decode(str));

String categoryModelToJson(CategoryModel data) => json.encode(data.toJson());

class CategoryModel {
  String? title;
  List<Category>? data;

  CategoryModel({
    this.title,
    this.data,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) => CategoryModel(
    title: json["title"],
    data: json["data"] == null ? [] : List<Category>.from(json["data"]!.map((x) => Category.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "title": title,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class Category {
  int? id;
  String? categoryName;
  String? slug;
  String? categoryDesc;
  bool? showHome;
  String? image;
  bool? status;

  Category({
    this.id,
    this.categoryName,
    this.slug,
    this.categoryDesc,
    this.showHome,
    this.image,
    this.status,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json["id"],
    categoryName: json["category_name"],
    slug: json["slug"],
    categoryDesc: json["category_desc"],
    showHome: json["show_home"],
    image: json["image"],
    status: json["status"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "category_name": categoryName,
    "slug": slug,
    "category_desc": categoryDesc,
    "show_home": showHome,
    "image": image,
    "status": status,
  };
}
