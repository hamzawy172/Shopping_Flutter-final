import 'package:flutter/gestures.dart';

class ProductsModel {
  bool status;
  String message;
  List<dynamic> data;

  ProductsModel({
    required this.data,
    required this.message,
    required this.status,
  });

  factory ProductsModel.fromjson(Map<String, dynamic> json) {
    return ProductsModel(
      data: json["data"],
      message: json["message"],
      status: json["status"],
    );
  }
}
