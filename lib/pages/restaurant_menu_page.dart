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
              const SizedBox(height: 24),
              Text('Menu', style: theme.textTheme.titleLarge),
              const SizedBox(height: 8),
              for (final item in restaurant.menu)
                Card(
                  clipBehavior: Clip.antiAlias,
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: SizedBox(
                        width: 64,
                        height: 52,
                        child: item.imagePath == null
                            ? const Icon(Icons.restaurant_outlined)
                            : Image.asset(
                                item.imagePath!,
                                fit: BoxFit.cover,
                                alignment: item.imagePath!.endsWith(
                                  'banniere_accueil.png',
                                )
                                    ? Alignment.centerRight
                                    : Alignment.center,
                              ),
                      ),
                    ),
                    title: Text(item.name),
                    subtitle: Text(item.description),
                    trailing: Text(
                      item.displayPrice,
                      style: TextStyle(
                        color: theme.colorScheme.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (context) => ProductDetailPage(item: item),
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}