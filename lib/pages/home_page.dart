import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('QuickDelivery')),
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
            ],
          ),
        ),
      ),
    );
  }
}
