import 'package:flutter/material.dart';

import '../data/restaurants.dart';
import 'restaurant_menu_page.dart';
import 'search_page.dart';
import 'cart_page.dart';
import 'profile_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
  title: const Text('QuickDelivery'),
  actions: [
    IconButton(
      tooltip: 'Ouvrir le panier',
      icon: const Icon(Icons.shopping_bag_outlined),
      onPressed: () {
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (context) => const CartPage(),
          ),
        );
      },
    ),
    IconButton(
      tooltip: 'Ouvrir le profil',
      icon: const Icon(Icons.person_outline),
      onPressed: () {
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (context) => const ProfilePage(),
          ),
        );
      },
    ),
  ],
),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                'Qu’est-ce qu’on mange ?',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              Card(
                color: theme.colorScheme.surface,
                elevation: 0,
                clipBehavior: Clip.antiAlias,
                child: ListTile(
                  leading: const Icon(Icons.search),
                  title: const Text('Rechercher un restaurant'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (context) => const SearchPage(),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              Container(
                constraints: const BoxConstraints(minHeight: 220),
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  borderRadius: BorderRadius.circular(24),
                  image: const DecorationImage(
                    image: AssetImage('assets/images/banniere_accueil.png'),
                    fit: BoxFit.cover,
                    alignment: Alignment.centerRight,
                    colorFilter: ColorFilter.mode(
                      Color(0x33000000),
                      BlendMode.darken,
                    ),
                  ),
                ),
                child: Text(
                  'Les saveurs de ton quartier',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: theme.colorScheme.onPrimary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 28),
              Text(
                'Catégories',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  Chip(
                    avatar: Icon(Icons.lunch_dining_outlined),
                    label: Text('Burgers'),
                  ),
                  Chip(
                    avatar: Icon(Icons.local_pizza_outlined),
                    label: Text('Pizzas'),
                  ),
                  Chip(
                    avatar: Icon(Icons.set_meal_outlined),
                    label: Text('Sushis'),
                  ),
                  Chip(
                    avatar: Icon(Icons.icecream_outlined),
                    label: Text('Desserts'),
                  ),
                ],
              ),
              const SizedBox(height: 28),
              Text(
                'Restaurants populaires',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              for (final restaurant in restaurants)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Card(
                    color: theme.colorScheme.surface,
                    elevation: 0,
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: theme.colorScheme.primaryContainer,
                        foregroundColor: theme.colorScheme.onPrimaryContainer,
                        child: const Icon(Icons.restaurant_outlined),
                      ),
                      title: Text(restaurant.name),
                      subtitle: Text(
                        '${restaurant.category} • ${restaurant.deliveryTime}',
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.star_rounded,
                            size: 18,
                            color: theme.colorScheme.primary,
                          ),
                          const SizedBox(width: 4),
                          Text(restaurant.rating),
                        ],
                      ),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (context) =>
                                RestaurantMenuPage(restaurant: restaurant),
                          ),
                        );
                      },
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