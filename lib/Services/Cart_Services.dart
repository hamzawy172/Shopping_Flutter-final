import 'package:dio/dio.dart';
import 'package:ecommerce_app/Models/Cart_Model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CartServices {
  static Dio dio = Dio();

  static Future<CartModel> getcart() async {
    try {
      SharedPreferences preferences = await SharedPreferences.getInstance();
      String? token = preferences.getString("key");
      Response response = await dio.get(
        "https://e-shoppingapi.runasp.net/api/cart",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
      return CartModel.fromjson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<void> addtocart({required int id, int quantity = 1}) async {
    try {
      SharedPreferences preferences = await SharedPreferences.getInstance();
      String? token = preferences.getString("key");
        await dio.post(
        "https://e-shoppingapi.runasp.net/api/Cart",
        options: Options(headers: {"Authorization": "Bearer $token"}),
        data: {"ProductId": id, "Quantity": quantity},
      );
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<void> updatequantity({
    required int id,
    int quantity = 1,
  }) async {
    try {
      SharedPreferences preferences = await SharedPreferences.getInstance();
      String? token = preferences.getString("key");
      Response response = await dio.put(
        "https://e-shoppingapi.runasp.net/api/cart/$id",
        options: Options(headers: {"Authorization": "Bearer $token"}),
        data: {"quantity": quantity},
      );
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<void> deletecart({required int id}) async {
    try {
      SharedPreferences preferences = await SharedPreferences.getInstance();
      String? token = preferences.getString("key");

      Response response = await dio.delete(
        "https://e-shoppingapi.runasp.net/api/cart/$id",
        options: Options(headers: {"Authorization": "Bearer $token"}),
      );
    } catch (e) {
      throw Exception(e);
    }
  }
}
