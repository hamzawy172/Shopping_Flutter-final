import 'package:ecommerce_app/Models/Auth_Model.dart';
import 'package:ecommerce_app/Services/Auth_Service.dart';
import 'package:flutter/material.dart';

class AuthProvider extends ChangeNotifier {
  AuthModel? registerModel;
  AuthModel? loginModel;

  Future<void> signupprovider({
    required String name,
    required String email,
    required String password,
    required String phone,
  }) async {
    registerModel = await AuthService.signup(
      name: name,
      email: email,
      password: password,
      phone: phone,
    );
    notifyListeners();
  }

  Future<void> loginprovider({
    required String email,
    required String password,
  }) async {
    loginModel = await AuthService.login(email: email, password: password);
  }
}
