// lib/screens/checkout_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Acessa a sacola para ler os dados
    final cart = Provider.of<CartProvider>(context);
    final cartItems = cart.items.values.toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Fechar Pedido'),
      ),
      body: Column(
        children: <Widget>[
          // Lista dos itens na sacola
          Expanded(
            child: ListView.builder(
              itemCount: cart.itemCount,
              itemBuilder: (ctx, i) {
                final item = cartItems[i];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(item.product.imageUrl),
                  ),
                  title: Text(item.product.name),
                  subtitle: Text(
                      'Subtotal: R\$ ${(item.product.price * item.quantity).toStringAsFixed(2)}'),
                  trailing: Text('${item.quantity}x'),
                );
              },
            ),
          ),
          // Sumário do total
          Card(
            margin: const EdgeInsets.all(15),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  const Text('Total', style: TextStyle(fontSize: 20)),
                  const Spacer(),
                  Chip(
                    label: Text(
                      'R\$ ${cart.totalAmount.toStringAsFixed(2)}',
                      style: TextStyle(
                        color: Theme.of(context)
                            .primaryTextTheme
                            .headlineLarge
                            ?.color,
                      ),
                    ),
                    backgroundColor: Theme.of(context).primaryColor,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            child: const Text('FINALIZAR COMPRA'),
            onPressed: () {
              // Aqui você adicionaria a lógica para processar o pagamento
              print('Pedido finalizado!');
              Provider.of<CartProvider>(context, listen: false).clearCart();
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
