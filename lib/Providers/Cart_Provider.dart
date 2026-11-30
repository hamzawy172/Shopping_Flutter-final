import 'package:ecommerce_app/Models/Cart_Model.dart';
import 'package:ecommerce_app/Services/Cart_Services.dart';
import 'package:flutter/material.dart';

class CartProvider extends ChangeNotifier {
  CartModel? cartModel;

  Future<void> getcartprovider() async {
    cartModel = await CartServices.getcart();
    notifyListeners();
  }

  Future<void> addtocartprovider({
    required int id,
    required int quantity,
  }) async {
    await CartServices.addtocart(id: id, quantity: quantity);
    await getcartprovider();
  }

  Future<void> increase({required int id, required int quantity}) async {
    await CartServices.updatequantity(id: id, quantity: quantity + 1);
    await getcartprovider();
  }

  Future<void> decrease({required int id, required int quantity}) async {
    await CartServices.updatequantity(id: id, quantity: quantity - 1);
    await getcartprovider();
  }

  Future<void> deletecart({required int id}) async {
    await CartServices.deletecart(id: id);
    await getcartprovider();
  }
}
