import 'package:flutter/material.dart';

import '../models/restaurant.dart';

import 'product_detail_page.dart';

class RestaurantMenuPage extends StatelessWidget {
  const RestaurantMenuPage({super.key, required this.restaurant});

  final Restaurant restaurant;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(restaurant.name)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                restaurant.name,
                style: theme.textTheme.headlineMedium,
              ),
              const SizedBox(height: 8),
              Text(
                '${restaurant.category} • ${restaurant.deliveryTime}'
                ' • Note ${restaurant.rating}/5',
              ),
              const SizedBox(height: 28),
              Text('Menu', style: theme.textTheme.titleLarge),
              const SizedBox(height: 8),
              for (final item in restaurant.menu)
                Card(
                  child: ListTile(
                    title: Text(item.name),
                    onTap: () {
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (context) => ProductDetailPage(item: item),
    ),
  );
},
                    subtitle: Text(item.description),
                    trailing: Text(
                      item.displayPrice,
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}