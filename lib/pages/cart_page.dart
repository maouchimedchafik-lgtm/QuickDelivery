import 'package:flutter/material.dart';

import '../services/cart.dart';
import 'checkout_page.dart';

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
                        subtitle: Row(
  mainAxisSize: MainAxisSize.min,
  children: [
    IconButton(
      tooltip: 'Diminuer la quantité',
      onPressed: entry.value > 1
          ? () => cart.setQuantity(entry.key, entry.value - 1)
          : null,
      icon: const Icon(Icons.remove),
    ),
    Text('${entry.value}'),
    IconButton(
      tooltip: 'Augmenter la quantité',
      onPressed: () => cart.setQuantity(entry.key, entry.value + 1),
      icon: const Icon(Icons.add),
    ),
  ],
),
                        trailing: Row(
  mainAxisSize: MainAxisSize.min,
  children: [
    Text(entry.key.priceForQuantity(entry.value)),
    IconButton(
      tooltip: 'Supprimer du panier',
      onPressed: () => cart.remove(entry.key),
      icon: const Icon(Icons.delete_outline),
    ),
  ],
),
                      ),
                    ),
                    const SizedBox(height: 16),
FilledButton(
  onPressed: () {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (context) => const CheckoutPage()),
    );
  },
  child: const Text('Continuer vers la livraison'),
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