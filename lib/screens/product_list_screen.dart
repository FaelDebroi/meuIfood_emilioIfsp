// lib/screens/product_list_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product_model.dart';
import '../providers/cart_provider.dart';
import 'product_detail_screen.dart';
import 'checkout_screen.dart';

class ProductListScreen extends StatelessWidget {
  ProductListScreen({super.key});

  // Dados de exemplo (no mundo real, isso viria de uma API)
  final List<Product> products = [
    Product(
        id: 1,
        name: 'Hambúrguer Clássico',
        price: 25.50,
        imageUrl:
            'https://media.istockphoto.com/id/2217811114/pt/foto/close-up-of-gourmet-burger-with-bacon-and-melted-cheese-on-rustic-background.jpg?s=2048x2048&w=is&k=20&c=UVcnknyT_4vOXY7hAyuQ3_XPpm-rQRLxj3XTAhefokA=',
        description: 'Um delicioso hambúrguer com queijo, alface e tomate.'),
    Product(
        id: 2,
        name: 'Pizza de Calabresa',
        price: 45.00,
        imageUrl:
            'https://media.istockphoto.com/id/1281272474/pt/foto/pizza-onions-and-nduja.jpg?s=2048x2048&w=is&k=20&c=Sjwe-OHfb3NmG9IITwialYeAaZeUE6q2yNYWIYFHpyM=',
        description: 'Pizza grande com muita calabresa e cebola.'),
    Product(
        id: 3,
        name: 'Porção de Batata Frita',
        price: 15.00,
        imageUrl:
            'https://media.istockphoto.com/id/2205880701/pt/foto/a-plate-of-fries-and-sauce.jpg?s=2048x2048&w=is&k=20&c=zxGj9-q6fZBBrAfCc9_g0S1Z8fJVAYqF-2e_I2Qzx6o=',
        description: 'Batatas fritas crocantes e sequinhas.'),
    Product(
        id: 4,
        name: 'Refrigerante Lata',
        price: 5.00,
        imageUrl:
            'https://media.istockphoto.com/id/2197571750/pt/foto/colorful-soda-cans-covered-with-condensed-water-droplets-packed-closely-illustration-of-the.jpg?s=2048x2048&w=is&k=20&c=6G83nuGARstbh3rYzQJh1JH_PwV10QdkGw7AUMrIOFo=',
        description: 'Lata de 350ml do seu refrigerante favorito.'),
  ];

  @override
  Widget build(BuildContext context) {
    // Acessando o provedor da sacola
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Cardápio'),
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (ctx, i) => Card(
          margin: const EdgeInsets.all(10),
          child: ListTile(
            leading: Image.network(products[i].imageUrl,
                width: 80, fit: BoxFit.cover),
            title: Text(products[i].name),
            subtitle: Text('R\$ ${products[i].price.toStringAsFixed(2)}'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) =>
                      ProductDetailScreen(product: products[i]),
                ),
              );
            },
          ),
        ),
      ),
      // Barra de navegação inferior que só aparece se a sacola não estiver vazia
      bottomNavigationBar: cart.itemCount > 0
          ? BottomAppBar(
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    TextButton.icon(
                      icon: const Icon(Icons.delete_sweep, color: Colors.red),
                      label: const Text('Limpar Sacola',
                          style: TextStyle(color: Colors.red)),
                      onPressed: () {
                        // Limpa a sacola usando o método do provider
                        Provider.of<CartProvider>(context, listen: false)
                            .clearCart();
                      },
                    ),
                    ElevatedButton(
                      child: const Text('Fechar Pedido'),
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                              builder: (context) => CheckoutScreen()),
                        );
                      },
                    ),
                  ],
                ),
              ),
            )
          : null, // Se a sacola estiver vazia, não mostra nada
    );
  }
}
