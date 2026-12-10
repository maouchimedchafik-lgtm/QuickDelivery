import 'package:flutter/material.dart';

import '../data/restaurants.dart';
import 'restaurant_menu_page.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    final search = query.trim().toLowerCase();
    final results = restaurants.where((restaurant) {
      return restaurant.name.toLowerCase().contains(search) ||
          restaurant.category.toLowerCase().contains(search);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Recherche')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 760),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              TextField(
                autofocus: true,
                decoration: const InputDecoration(
                  labelText: 'Nom ou catégorie',
                  prefixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) {
                  setState(() {
                    query = value;
                  });
                },
              ),
              const SizedBox(height: 20),
              if (results.isEmpty) const Text('Aucun restaurant trouvé.'),
              for (final restaurant in results)
                Card(
                  child: ListTile(
                    title: Text(restaurant.name),
                    onTap: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (context) =>
                              RestaurantMenuPage(restaurant: restaurant),
                        ),
                      );
                    },
                    subtitle: Text(
                      '${restaurant.category} • ${restaurant.deliveryTime}',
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
