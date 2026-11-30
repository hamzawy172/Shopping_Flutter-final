import 'package:ecommerce_app/Models/Products_Model.dart';
import 'package:ecommerce_app/Services/Products_Service.dart';
import 'package:flutter/material.dart';

class ProductsProvider extends ChangeNotifier {
  ProductsModel? productsModel;

  Future<void> getprodutsprovider() async {
    productsModel = await ProductsService.getproducts();
    notifyListeners();
  }

  Future<void> searchname({required String name}) async {
    productsModel = await ProductsService.searchbyname(name: name);
    notifyListeners();
  }
}
