class MenuItem {
  const MenuItem({
    required this.name,
    required this.description,
    required this.priceInCents,
  });

  final String name;
  final String description;
  final int priceInCents;

String get displayPrice => priceForQuantity(1);

String priceForQuantity(int quantity) {
  final totalInCents = priceInCents * quantity;
  final total = (totalInCents / 100).toStringAsFixed(2).replaceAll('.', ',');
  return '$total \$';
}
}