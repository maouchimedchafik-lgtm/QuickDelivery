class MenuItem {
  const MenuItem({
    required this.name,
    required this.description,
    required this.priceInCents,
  });

  final String name;
  final String description;
  final int priceInCents;

  String get displayPrice =>
      '${(priceInCents / 100).toStringAsFixed(2).replaceAll('.', ',')} \$';
}