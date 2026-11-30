import 'package:dio/dio.dart';
import 'package:ecommerce_app/Models/Auth_Model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static Dio dio = Dio();

  static Future<AuthModel> signup({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    try {
      Response response = await dio.post(
        "https://e-shoppingapi.runasp.net/api/auth/register",
        data: {
          "name": name,
          "email": email,
          "phone": phone,
          "password": password,
        },
      );
      return AuthModel.fromjson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }

  static Future<AuthModel> login({
    required String email,
    required String password,
  }) async {
    try {
      Response response = await dio.post(
        "https://e-shoppingapi.runasp.net/api/auth/login",
        data: {"email": email, "password": password},
      );
      SharedPreferences preferences = await SharedPreferences.getInstance();

      await preferences.setString("key", response.data["data"]["token"]);

      return AuthModel.fromjson(response.data);
    } catch (e) {
      throw Exception(e);
    }
  }
}
