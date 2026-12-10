import '../models/restaurant.dart';

import '../models/menu_item.dart';
const restaurants = [
  Restaurant(
    name: 'Le Comptoir Burger',
    category: 'Burgers',
    rating: '4,8',
    deliveryTime: '20–30 min',
    menu: [
  MenuItem(
    name: 'Double smash burger',
    description: 'Deux galettes, cheddar fondu, cornichons et sauce maison.',
    priceInCents: 1299,
  ),
],
  ),
  Restaurant(
    name: 'Four & Basilic',
    category: 'Pizzas',
    rating: '4,6',
    deliveryTime: '25–35 min',
menu: [
  MenuItem(
    name: 'Pizza margherita',
    description: 'Sauce tomate, mozzarella et basilic frais.',
    priceInCents: 1499,
  ),
],
  ),
  Restaurant(
    name: 'Atelier Maki',
    category: 'Sushis',
    rating: '4,7',
    deliveryTime: '30–40 min',
    menu: [
  MenuItem(
    name: 'Maki saumon avocat',
    description: 'Huit morceaux avec saumon, avocat et riz vinaigré.',
    priceInCents: 1199,
  ),
],
  ),
];