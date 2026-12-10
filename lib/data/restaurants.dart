import '../models/menu_item.dart';
import '../models/restaurant.dart';

const restaurants = [
  Restaurant(
    name: 'Le Comptoir Burger',
    category: 'Burgers',
    rating: '4,8',
    deliveryTime: '20–30 min',
    menu: [
      MenuItem(
        name: 'Double smash burger',
        description: 'Deux galettes, cheddar, cornichons et sauce maison.',
        priceInCents: 1299,
        imagePath: 'assets/images/banniere_accueil.png',
      ),
      MenuItem(
        name: 'Burger classique',
        description: 'Bœuf grillé, cheddar, laitue et tomate.',
        priceInCents: 1099,
        imagePath: 'assets/images/burger_classique.png',
      ),
      MenuItem(
        name: 'Burger poulet croustillant',
        description: 'Poulet pané, salade de chou et sauce épicée.',
        priceInCents: 1199,
        imagePath: 'assets/images/burger_poulet.png',
      ),
      MenuItem(
        name: 'Frites maison',
        description: 'Frites dorées avec une pincée de sel.',
        priceInCents: 499,
        imagePath: 'assets/images/frites_maison.png',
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
        imagePath: 'assets/images/pizza_margherita.png',
      ),
      MenuItem(
        name: 'Pizza pepperoni',
        description: 'Sauce tomate, mozzarella et rondelles de pepperoni.',
        priceInCents: 1699,
        imagePath: 'assets/images/pizza_pepperoni.png',
      ),
      MenuItem(
        name: 'Pizza végétarienne',
        description: 'Mozzarella, poivrons, champignons et olives noires.',
        priceInCents: 1599,
        imagePath: 'assets/images/pizza_vegetarienne.png',
      ),
      MenuItem(
        name: 'Tiramisu',
        description: 'Crème au mascarpone, biscuits au café et cacao.',
        priceInCents: 649,
        imagePath: 'assets/images/tiramisu.png',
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
        description: 'Saumon, avocat et riz vinaigré roulés dans du nori.',
        priceInCents: 1199,
        imagePath: 'assets/images/maki_saumon_avocat.png',
      ),
      MenuItem(
        name: 'Maki California',
        description: 'Rouleaux au surimi, avocat, concombre et sésame.',
        priceInCents: 1099,
        imagePath: 'assets/images/maki_california.png',
      ),
      MenuItem(
        name: 'Nigiri saumon',
        description: 'Tranches de saumon sur du riz vinaigré.',
        priceInCents: 1299,
        imagePath: 'assets/images/nigiri_saumon.png',
      ),
      MenuItem(
        name: 'Gyoza au poulet',
        description: 'Raviolis japonais grillés, servis avec une sauce soja.',
        priceInCents: 799,
        imagePath: 'assets/images/gyoza_poulet.png',
      ),
    ],
  ),
];