import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: ProductPage(),
  ));
}

class Product {
  String name;
  int price;

  Product({required this.name, required this.price});
}
class ProductPage extends StatefulWidget {
  const ProductPage({super.key});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  List<Product> products = [
  ];

  void addProduct(Product product) {
    setState(() {
      products.add(product);
    });
    
  }

  void updateProduct(int index, Product product) {
    setState(() {
      products[index] = product;
    });
  }

  void deleteProduct(int index) {
    setState(() {
      products.removeAt(index);
    });
  }




  void showForm({Product? product, int? index}){
    TextEditingController nameController = TextEditingController(
    text:product?.name ?? "",
    );

    TextEditingController priceController = TextEditingController(
    text:product?.price.toString() ?? "",
    );

    showDialog(
      context: context, 
      builder:(context){
        return AlertDialog(
          title: Text(product == null ? "Tambag product" : "Update Product" ),
          content: Column(
            mainAxisSize: .min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(labelText: "Nama Product"),
              ),
              TextField(
                controller: priceController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: "Price Product"),
              )
            ],
          ),
          actions: [
            ElevatedButton(
              child: Text("Simpan"),
              onPressed: () {
                final newProduct = Product(name: nameController.text, 
                price: int.parse(priceController.text)
                ); 
                if (product == null) {
                  addProduct(newProduct);
                } else {
                  updateProduct(index!, newProduct);
                }

              }
            ),

          ],
        );


      },
    );

  }




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:Text('CRUD App Product'),
        backgroundColor: Colors.greenAccent,
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(products[index].name),
            subtitle: Text('Price: \$${products[index].price}'),
            trailing: Row(
              mainAxisSize: .min,
              children: [
                IconButton(
                  onPressed:() => showForm(product: products[index], index: index),
                  icon: Icon(Icons.edit),
                ),
                IconButton(
                  onPressed:() => deleteProduct(index),
                  icon: Icon(Icons.delete),
                ),
              ]
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () => showForm(),
        child: Icon(Icons.add),
      ),
    );
  }
}