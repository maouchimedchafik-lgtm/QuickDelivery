import 'package:flutter/material.dart';

import '../services/cart.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Panier')),
      body: ListenableBuilder(
        listenable: cart,
        builder: (context, child) {
          final quantities = cart.quantities;

          if (quantities.isEmpty) {
            return const Center(child: Text('Ton panier est vide.'));
          }

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 640),
              child: ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  for (final entry in quantities.entries)
                    Card(
                      child: ListTile(
                        title: Text(entry.key.name),
                        subtitle: Text('Quantité ${entry.value}'),
                        trailing: Text(entry.key.priceForQuantity(entry.value)),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}