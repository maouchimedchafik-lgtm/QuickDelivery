import 'package:flutter/material.dart';

import '../models/menu_item.dart';
import '../services/cart.dart';
import 'cart_page.dart';

class ProductDetailPage extends StatefulWidget {
  const ProductDetailPage({super.key, required this.item});

  final MenuItem item;

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final item = widget.item;
    final imagePath = item.imagePath;

    return Scaffold(
      appBar: AppBar(title: const Text('Détail du plat')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              if (imagePath != null) ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    imagePath,
                    width: double.infinity,
                    height: 240,
                    fit: BoxFit.cover,
                    alignment: imagePath.endsWith('banniere_accueil.png')
                        ? Alignment.centerRight
                        : Alignment.center,
                  ),
                ),
                const SizedBox(height: 20),
              ],
              Text(item.name, style: theme.textTheme.headlineMedium),
              const SizedBox(height: 8),
              Text(item.description, style: theme.textTheme.bodyLarge),
              const SizedBox(height: 12),
              Text('${item.displayPrice} par portion'),
              const SizedBox(height: 24),
              Card(
                color: theme.colorScheme.primaryContainer,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Quantité', style: theme.textTheme.titleMedium),
                      Row(
                        children: [
                          IconButton(
                            tooltip: 'Diminuer la quantité',
                            onPressed: quantity > 1
                                ? () => setState(() => quantity--)
                                : null,
                            icon: const Icon(Icons.remove),
                          ),
                          Text('$quantity', style: theme.textTheme.titleLarge),
                          IconButton(
                            tooltip: 'Augmenter la quantité',
                            onPressed: () => setState(() => quantity++),
                            icon: const Icon(Icons.add),
                          ),
                        ],
                      ),
                      Text(
                        'Total • ${item.priceForQuantity(quantity)}',
                        style: theme.textTheme.titleLarge,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () {
                  cart.add(item, quantity);
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (context) => const CartPage(),
                    ),
                  );
                },
                icon: const Icon(Icons.add_shopping_cart),
                label: const Text('Ajouter au panier'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}