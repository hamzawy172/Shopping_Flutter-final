import 'package:ecommerce_app/Providers/Cart_Provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Cart Page",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Consumer<CartProvider>(
        builder: (context, value, child) {
          if (value.cartModel == null) {
            value.getcartprovider();
            return Center(child: CircularProgressIndicator());
          } else {
            return ListView.builder(
              itemCount: value.cartModel!.data!.length,
              itemBuilder: (context, index) {
                var item = value.cartModel!.data?[index];
                return ListTile(
                  title: Text(item["productName"]),
                  subtitle: Text("${item["price"]}\$"),
                  leading: Image.network(item["image"]),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () {
                          value.increase(
                            id: item["id"],
                            quantity: item["quantity"],
                          );
                        },
                        icon: Icon(Icons.add, color: Colors.green),
                      ),
                      Text("${item["quantity"]}"),
                      IconButton(
                        onPressed: () {
                          value.decrease(
                            id: item["id"],
                            quantity: item["quantity"],
                          );
                        },
                        icon: Icon(Icons.remove, color: Colors.green),
                      ),
                      IconButton(
                        onPressed: () {
                          value.deletecart(id: item["id"]);
                        },
                        icon: Icon(Icons.delete, color: Colors.red),
                      ),
                    ],
                  ),
                );
              },
            );
          }
        },
      ),
    );
  }
}
