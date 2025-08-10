import 'package:flutter/material.dart';
import 'package:product_list/login_screen.dart';

void main(){
  runApp(ProductListApp());
}


class ProductListApp extends StatelessWidget {
  const ProductListApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Product List",
      home: ProductListPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ProductListPage extends StatelessWidget {

  final List<Map<String, dynamic>> products = [
    {
      'name': 'Wireless Headphones',
      'price': 2499,
      'image': 'assets/images/wirelesshdp.png'
    },
    {
      'name': 'Samrt Watch',
      'price': 1499,
      'image': 'assets/images/watch.png'
    },
    {
      'name': 'Bluetooth Speaker',
      'price': 3499,
      'image': 'assets/images/blespeaker.png'
    },
    {
      'name': 'USB Charge Cable',
      'price': 499,
      'image': 'assets/images/usb.png'
    }
  ];
  ProductListPage({super.key});

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Product List"),
        actions: [
          // Logout Button
          IconButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => LoginScreen()),
              );
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index){
          var product = products[index];
          return Card(
            margin: EdgeInsets.all(12),
            child: ListTile(
              leading: SizedBox(
                width: 50,
                height: 50,
                child: Image.asset(product['image']),
              ),
              title: Text(product['name']),
              subtitle: Text("₹${product['price']}"),
              trailing: ElevatedButton(onPressed: (){
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Item Added to Cart🤘")));
              }, child: Text("Add Cart")),
            ),
          );
        },
      ),
    );
  }
}