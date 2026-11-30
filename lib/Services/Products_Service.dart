import 'package:dio/dio.dart';
import 'package:ecommerce_app/Models/Products_Model.dart';

class ProductsService {
  static Dio dio = Dio();

  static Future<ProductsModel> getproducts() async {
    try {
      Response response = await dio.get(
        "https://e-shoppingapi.runasp.net/api/products",
      );
      return ProductsModel.fromjson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<ProductsModel> searchbyname({required String name}) async {
    try {
      Response response = await dio.get(
        "https://e-shoppingapi.runasp.net/api/products",
        queryParameters: {"name": name},
      );
      return ProductsModel.fromjson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }
}
