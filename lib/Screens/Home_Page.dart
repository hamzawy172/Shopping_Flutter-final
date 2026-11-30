import 'package:ecommerce_app/Providers/Cart_Provider.dart';
import 'package:ecommerce_app/Providers/Products_Provider.dart';
import 'package:ecommerce_app/Screens/Cart_Page.dart';
import 'package:ecommerce_app/Screens/Product_Details_Page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final providerObject = Provider.of<CartProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Products",
          style: TextStyle(
            fontSize: 20,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.teal,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CartPage()),
              );
            },
            icon: Icon(Icons.shopping_cart),
          ),
        ],
      ),
      body: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SearchBar(
            leading: const Icon(Icons.search),
            hintText: "Search.....",
            onChanged: (value) {
              print("USER TYPED: $value");

              if (value.trim().isNotEmpty) {
                context.read<ProductsProvider>().searchname(name: value.trim());
              } else {
                context.read<ProductsProvider>().getprodutsprovider();
              }
            },
          ),

          Consumer<ProductsProvider>(
            builder: (context, value, child) {
              final products = value.productsModel?.data;

              if (products == null) {
                value.getprodutsprovider();
                return Center(child: CircularProgressIndicator());
              }
              return Expanded(
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                  ),
                  itemCount: value.productsModel!.data.length,
                  itemBuilder: (context, index) {
                    final obj = value.productsModel!.data[index];
                    return Container(
                      width: 10,
                      height: 10,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ProductDetailsPage(
                                product: value.productsModel!.data[index],
                              ),
                            ),
                          );
                        },
                        child: Card(
                          elevation: 4,
                          child: Column(
                            children: [
                              SizedBox(
                                child: Image.network(obj["image"]),
                                width: 100,
                                height: 100,
                              ),

                              Text(
                                obj["name"],
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 10),
                              Text(obj["description"], maxLines: 2),
                              SizedBox(height: 18),
                              Text(
                                "Price : ${obj["price"]}\$",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              SizedBox(height: 25),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.teal,
                                ),
                                onPressed: () async {
                                  await providerObject.addtocartprovider(
                                    id: value.productsModel!.data[index]["id"],
                                    quantity: 1,
                                  );
                                },
                                child: Text(
                                  "Add to cart",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
