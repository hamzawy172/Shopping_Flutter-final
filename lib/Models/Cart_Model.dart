class CartModel {
  bool status;
  String message;
  List<dynamic>? data;

  CartModel({required this.data, required this.message, required this.status});

  factory CartModel.fromjson(Map<String, dynamic> json) {
    return CartModel(
      data: json["data"],
      message: json["message"],
      status: json["status"],
    );
  }
}